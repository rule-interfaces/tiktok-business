public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts1.Tool {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TargetingCategory: TargetingCategory.Interface, Sendable {
        public protocol Interface {
            func recommend(
                _ request: TikTokBusinessContracts1.Tool.TargetingCategory.Request.Recommend
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.TargetingCategory.Reply.Recommend
        }
    }
}

extension TikTokBusinessContracts1.Tool.TargetingCategory: HTTP.Interface {}

extension TikTokBusinessContracts1.Tool.TargetingCategory.Recommend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/tool/targeting_category/recommend"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Tool.TargetingCategory.Request.Recommend.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.TargetingCategory.Reply.Recommend.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.TargetingCategory.Reply.Recommend.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.TargetingCategory {
    public enum Request {}
}

extension TikTokBusinessContracts1.Tool.TargetingCategory.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommend: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var appId: String?
        public var regionCodes: [String]?

        public init(advertiserId: String, appId: String? = nil, regionCodes: [String]? = nil) {
            self.advertiserId = advertiserId
            self.appId = appId
            self.regionCodes = regionCodes
        }
    }
}

extension TikTokBusinessContracts1.Tool.TargetingCategory {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Tool.TargetingCategory.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommend: Hashable, Sendable, JSON.Coded {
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
