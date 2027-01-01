import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing
import TikTok_Business
import TikTok_Business_Test_Support

@Suite struct `TikTok.Business.API Tests` {}

extension `TikTok.Business.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func answering(_ body: Swift.String, _ status: IETF.RFC.`9110`.Status = .ok) -> TikTok.Business.Path {
        TikTok.Business.Path(
            TikTok.Business.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the campaign of TikTok's own sample is written as its SDK writes it`() throws {
        let call = TikTok.Business.API.Call.campaign(
            .create(
                .init(
                    advertiserId: "YOUR_ADVERTISER_ID",
                    campaignName: "SDK-Campaign",
                    objectiveType: "APP_PROMOTION",
                    appPromotionType: "APP_INSTALL",
                    budget: 50,
                    budgetMode: "BUDGET_MODE_TOTAL"
                )
            )
        )
        let request = try TikTok.Business.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/open_api/v1.3/campaign/create/")
        let sent = try Self.json(Self.text(request.content))
        #expect(sent.object?.count == 6)
        #expect(sent["objective_type"] == "APP_PROMOTION")
        #expect(sent["budget"] == 50)
        #expect(try TikTok.Business.API.Laws.reads(call))
    }

    @Test
    func `a filter and a list in an address are each one parameter of JSON`() throws {
        let call = TikTok.Business.API.Call.ad(
            .get(.init(.init(advertiserId: "7", filtering: .init(.init(adIds: ["1"])), page: 2, fields: .init(["ad_id", "ad_name"]))))
        )
        let reference = try TikTok.Business.API.router.request(for: call).target.reference

        #expect(
            reference
                == "/open_api/v1.3/ad/get/?advertiser_id=7&filtering=%7B%22ad_ids%22:%5B%221%22%5D%7D&page=2&fields=%5B%22ad_id%22,%22ad_name%22%5D"
        )
        #expect(try TikTok.Business.API.Laws.reads(call))
    }

    @Test
    func `the members a description names are properties of the data, and the others are kept`() async throws {
        let tiktok = Self.answering(#"{"code":0,"message":"OK","request_id":"r","data":{"total_adgroup_quota":9,"used_adgroup_quota":2,"new":true}}"#)
        let reply = try await tiktok.adgroup.quota(advertiserId: "7")

        #expect(reply.data?.totalAdgroupQuota == 9)
        #expect(reply.data?.usedAdgroupQuota == 2)
        #expect(reply.data?.additional == ["new": true])
        #expect(reply.requestId == "r")
    }

    @Test
    func `data that no description names is JSON`() async throws {
        let tiktok = Self.answering(#"{"code":0,"data":{"campaign_id":"1"}}"#)

        let reply = try await tiktok.campaign.create(advertiserId: "7", campaignName: "a", objectiveType: "REACH")

        #expect(reply.data?["campaign_id"] == "1")
    }

    @Test
    func `an image is sent as a file beside its fields`() throws {
        let file = HTTP.Body.Multipart.File(name: "a.png", content: "png".utf8.map(Byte.init(bitPattern:)))
        let call = TikTok.Business.API.Call.file(.image(.ad(.upload(.init(imageFile: file, advertiserId: "7", imageSignature: "5289df737df57326fcdd22597afb1fac")))))
        let request = try TikTok.Business.API.router.request(for: call)

        #expect(request.target.reference == "/open_api/v1.3/file/image/ad/upload/")
        #expect(request.headers[.contentType].first?.text.hasPrefix("multipart/form-data; boundary=") == true)
        #expect(try TikTok.Business.API.Laws.reads(call))
    }

    @Test
    func `a value TikTok marks as no longer valid is none of the cases`() throws {
        let type = TikTok.Business.API.SmartPlus.Campaign.Request.Create.ObjectiveType.self

        #expect(type.init(rawValue: "APP_PROMOTION") == .appPromotion)
        #expect(type.init(rawValue: "APP_INSTALL") == .other("APP_INSTALL"))
    }
}

extension `TikTok.Business.API Tests` {
    typealias Explanation = TikTok.Business.Failure.Explanation

    @Test(
        arguments: [
            (
                #"{"code":40001,"message":"No permission","request_id":"r","data":{}}"#,
                .refused(Explanation(code: 40001, message: "No permission", requestId: "r", data: [:]))
            ),
            (#"{"code":40100,"message":"Too many"}"#, .limited(Explanation(code: 40100, message: "Too many"))),
            (
                #"{"code":20001,"message":"Partial","data":{"failed_events":[1]}}"#,
                .partial(Explanation(code: 20001, message: "Partial", data: ["failed_events": [1]]))
            ),
        ] as [(Swift.String, TikTok.Business.Failure)]
    )
    func `a code other than 0 is a failure, though the status is 200`(body: Swift.String, failure: TikTok.Business.Failure) async {
        await #expect(throws: failure) { _ = try await Self.answering(body).tool.language(advertiserId: "7") }
    }

    @Test
    func `a status without TikTok's answer is given as it is`() async {
        await #expect(throws: TikTok.Business.Failure.failed(.badGateway)) {
            _ = try await Self.answering("Bad Gateway", .badGateway).tool.language(advertiserId: "7")
        }
        await #expect(throws: TikTok.Business.Failure.limited(.init(code: 40100))) {
            _ = try await Self.answering(#"{"code":40100}"#, .badRequest).tool.language(advertiserId: "7")
        }
    }

    @Test(arguments: [
        TikTok.Business.Failure.refused(.init(code: 40002, message: "no")), .limited(.init(code: 40100)), .partial(.init(code: 20001)), .failed(.badGateway),
    ])
    func `a failure is written as it is read`(failure: TikTok.Business.Failure) throws {
        var response = HTTP.Router.Response(status: .ok)
        try TikTok.Business.Failure.refusal.serialize(failure, into: &response)

        #expect(try TikTok.Business.Failure.refusal.parse(&response) == failure)
    }
}

extension `TikTok.Business.API Tests` {
    @Test
    func `no token, code or secret is printed`() async throws {
        let token: TikTok.Business.Token = "hunter2"
        let request = TikTok.Business.API.Oauth2.Request.AccessToken(appId: "1", authCode: "hunter2", secret: "hunter2")
        let query = TikTok.Business.API.Oauth2.Advertiser.Request.GetQuery(appId: "1", secret: "hunter2")
        let reply = try await Self.answering(#"{"code":0,"data":{"access_token":"hunter2","scope":["hunter2"]}}"#)
            .oauth2.accessToken(appId: "1", authCode: "c", secret: "s")
        var dumped = ""
        dump((token, request, query, reply), to: &dumped)

        #expect(reply.data?.accessToken == "hunter2")
        #expect(!dumped.contains("hunter2"))
        #expect(!"\(token) \(request) \(query) \(reply)".contains("hunter2"))
    }

    @Test
    func `a call that gets no answer is unreachable`() async {
        struct Offline: Swift.Error {}
        let api = TikTok.Business.API(sending: { _ in throw Offline() })

        await #expect(throws: TikTok.Business.Failure.unreachable) {
            _ = try await TikTok.Business.Path(api).campaign.status.update(advertiserId: "7", campaignIds: ["1"], operationStatus: "DISABLE")
        }
    }

    @Test
    func `an answer that cannot be read is unreadable`() async {
        await #expect(throws: TikTok.Business.Failure.unreadable) {
            _ = try await Self.answering("not JSON").campaign.status.update(advertiserId: "7", campaignIds: ["1"], operationStatus: "DISABLE")
        }
    }
}
