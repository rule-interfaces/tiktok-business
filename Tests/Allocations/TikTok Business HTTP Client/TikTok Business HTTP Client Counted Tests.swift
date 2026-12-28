#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Testing
    import TikTok_Business
    import TikTok_Business_HTTP_Client

    extension Allocations {
        @Test
        func `Client without and with the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let token: TikTok.Business.Token = "token"
            Self.record("TikTok.Business.client(over:)", expected: 7) { Benchmark.consume(TikTok.Business.client(over: network)) }
            Self.record("TikTok.Business.client(token:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try TikTok.Business.client(token: token, over: network))
                } catch {}
            }
        }
    }
#endif
