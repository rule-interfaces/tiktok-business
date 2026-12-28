public import Form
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

extension TikTokBusinessContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func region(_ query: TikTokBusinessContracts3.Search.Request.RegionQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Search.Reply.Region
        }
    }
}

extension TikTokBusinessContracts3.Search: HTTP.Interface {}

extension TikTokBusinessContracts3.Search.Region: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/search/region"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.Search.Request.RegionQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Search.Reply.Region.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Search.Reply.Region.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Search {
    public enum Request {}
}

extension TikTokBusinessContracts3.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RegionQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var language: String?

        public init(advertiserId: String, language: String? = nil) {
            self.advertiserId = advertiserId
            self.language = language
        }
    }
}

extension TikTokBusinessContracts3.Search {
    public enum Reply {}
}

extension TikTokBusinessContracts3.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Region: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Search.Reply.Region.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Search.Reply.Region.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Search.Reply.Region {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var regionList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(regionList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.regionList = regionList
            self.additional = additional
        }
    }
}
