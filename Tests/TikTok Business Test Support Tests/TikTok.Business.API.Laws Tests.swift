import Testing
import TikTok_Business
import TikTok_Business_Test_Support

@Suite struct `TikTok.Business.API.Laws Tests` {}

extension `TikTok.Business.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: TikTok.Business.API.Call = .campaign(.create(.init(advertiserId: "7", campaignName: "SDK-Campaign", objectiveType: "APP_PROMOTION")))
        let api = TikTok.Business.API(sending: { request in
            guard request.target.reference == "/open_api/v1.3/campaign/create/" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"code":0,"message":"OK","request_id":"r"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try TikTok.Business.API.Laws.reads(call))
        let reply = try await TikTok.Business.Path(api).campaign.create(advertiserId: "7", campaignName: "SDK-Campaign", objectiveType: "APP_PROMOTION")
        #expect(reply.requestId == "r")
    }
}
