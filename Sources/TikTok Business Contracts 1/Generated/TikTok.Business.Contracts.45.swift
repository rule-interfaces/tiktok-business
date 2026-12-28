public import Form
public import Form_JSON
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts1.Tool.Diagnosis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func health(
                _ query: TikTokBusinessContracts1.Tool.Diagnosis.Search.Request.HealthQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Diagnosis.Search.Reply.Health
        }
    }
}

extension TikTokBusinessContracts1.Tool.Diagnosis.Search: HTTP.Interface {}

extension TikTokBusinessContracts1.Tool.Diagnosis.Search.Health: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/diagnosis/search/health"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Diagnosis.Search.Request.HealthQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Diagnosis.Search.Reply.Health.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Diagnosis.Search.Reply.Health.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Diagnosis.Search {
    public enum Request {}
}

extension TikTokBusinessContracts1.Tool.Diagnosis.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HealthQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var adgroupId: String?
        public var adIds: JSON.Text<[String]>?

        public init(advertiserId: String, adgroupId: String? = nil, adIds: JSON.Text<[String]>? = nil) {
            self.advertiserId = advertiserId
            self.adgroupId = adgroupId
            self.adIds = adIds
        }
    }
}

extension TikTokBusinessContracts1.Tool.Diagnosis.Search {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Tool.Diagnosis.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Health: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: JSON? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}
