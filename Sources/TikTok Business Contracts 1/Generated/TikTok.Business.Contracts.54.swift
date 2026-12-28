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

extension TikTokBusinessContracts1.Tool {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hashtag: Hashtag.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts1.Tool.Hashtag.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Hashtag.Reply.Get
            func recommend(_ query: TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Hashtag.Reply.Recommend
        }
    }
}

extension TikTokBusinessContracts1.Tool.Hashtag: HTTP.Interface {}

extension TikTokBusinessContracts1.Tool.Hashtag.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/hashtag/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Hashtag.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Hashtag.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Hashtag.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Hashtag.Recommend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/hashtag/recommend"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery.self).minimum(1, "keywords") { $0.keywords.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Hashtag.Reply.Recommend.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Hashtag.Reply.Recommend.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Hashtag {
    public enum Request {}
}

extension TikTokBusinessContracts1.Tool.Hashtag.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var keywordIds: JSON.Text<[String]>

        public init(advertiserId: String, keywordIds: JSON.Text<[String]>) {
            self.advertiserId = advertiserId
            self.keywordIds = keywordIds
        }
    }
}

extension TikTokBusinessContracts1.Tool.Hashtag.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RecommendQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var keywords: JSON.Text<[String]>
        public var `operator`: TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery.Operator?

        public init(advertiserId: String, keywords: JSON.Text<[String]>, operator: TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery.Operator? = nil) {
            self.advertiserId = advertiserId
            self.keywords = keywords
            self.`operator` = `operator`
        }
    }
}

extension TikTokBusinessContracts1.Tool.Hashtag {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Tool.Hashtag.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Hashtag.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Hashtag.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Hashtag.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommend: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Hashtag.Reply.Recommend.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Hashtag.Reply.Recommend.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Hashtag.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var keywordsStatus: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(keywordsStatus: JSON? = nil, additional: [String: JSON] = [:]) {
            self.keywordsStatus = keywordsStatus
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery.Operator {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery {
    public enum Operator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and = "AND"
        case or = "OR"
    }
}

extension TikTokBusinessContracts1.Tool.Hashtag.Reply.Recommend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var recommendKeywords: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(recommendKeywords: JSON? = nil, additional: [String: JSON] = [:]) {
            self.recommendKeywords = recommendKeywords
            self.additional = additional
        }
    }
}
