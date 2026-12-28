#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import TikTok_Business
    import TikTok_Business_HTTP_Client

    @Suite struct `TikTok.Business Tests` {}

    extension `TikTok.Business Tests` {
        private static func sent(
            token: TikTok.Business.Token? = "token",
            _ ask: (TikTok.Business.Path) async throws -> Void
        ) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"code":0,"message":"OK"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try token.map { try TikTok.Business.client(token: $0, over: network) } ?? TikTok.Business.client(over: network)
            try await ask(TikTok.Business.Path(TikTok.Business.API(over: client)))
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to TikTok, with the token in its header`() async throws {
            let request = try await Self.sent { tiktok in
                _ = try await tiktok.campaign.status.update(advertiserId: "7", campaignIds: ["1", "2"], operationStatus: "DISABLE")
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://business-api.tiktok.com/open_api/v1.3/campaign/status/update/")
            #expect(request.headers[TikTok.Business.Token.field].map(\.text) == ["token"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"advertiser_id":"7","campaign_ids":["1","2"],"operation_status":"DISABLE"}"#
            )
        }

        @Test
        func `the two calls whose file names another host go to the same one`() async throws {
            let update = try await Self.sent { _ = try await $0.dmp.customAudience.update(advertiserId: "7", customAudienceId: "1") }
            let rule = try await Self.sent {
                _ = try await $0.dmp.customAudience.rule.create(
                    advertiserId: "7",
                    audienceType: .engagement,
                    customAudienceName: "a",
                    ruleSpec: .init(inclusionRuleSet: .init(rules: [.init(retentionDays: 30)]))
                )
            }

            #expect(update.target.reference == "https://business-api.tiktok.com/open_api/v1.3/dmp/custom_audience/update/")
            #expect(rule.target.reference == "https://business-api.tiktok.com/open_api/v1.3/dmp/custom_audience/rule/create/")
        }

        @Test
        func `the token call sends the code and the secret in its body, and no token`() async throws {
            let request = try await Self.sent(token: nil) { _ = try await $0.oauth2.accessToken(appId: "1", authCode: "c", secret: "s") }

            #expect(request.target.reference == "https://business-api.tiktok.com/open_api/v1.3/oauth2/access_token/")
            #expect(request.headers[TikTok.Business.Token.field].isEmpty)
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"app_id":"1","auth_code":"c","secret":"s"}"#)
        }
    }
#endif
