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
    public struct InterestKeyword: InterestKeyword.Interface, Sendable {
        public protocol Interface {
            func recommend(
                _ query: TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Recommend
            func get(_ query: TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword: HTTP.Interface {}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Recommend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/interest_keyword/recommend"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Recommend.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Recommend.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/interest_keyword/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.self).minimum(1, "keyword_query") { $0.keywordQuery?.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword {
    public enum Request {}
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RecommendQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var keyword: String
        public var language: TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.Language?
        public var limit: Int64?
        public var mode: TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.Mode?
        public var audienceType: TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.AudienceType?

        public init(
            advertiserId: String,
            keyword: String,
            language: TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.Language? = nil,
            limit: Int64? = nil,
            mode: TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.Mode? = nil,
            audienceType: TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.AudienceType? = nil
        ) {
            self.advertiserId = advertiserId
            self.keyword = keyword
            self.language = language
            self.limit = limit
            self.mode = mode
            self.audienceType = audienceType
        }
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var filtering: JSON.Text<TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.Filtering>?
        public var keywordQuery: JSON.Text<[TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.KeywordQuery]>?

        public init(
            advertiserId: String,
            filtering: JSON.Text<TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.Filtering>? = nil,
            keywordQuery: JSON.Text<[TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.KeywordQuery]>? = nil
        ) {
            self.advertiserId = advertiserId
            self.filtering = filtering
            self.keywordQuery = keywordQuery
        }
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Reply {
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

extension TikTokBusinessContracts1.Tool.InterestKeyword.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.Language {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.Mode {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.AudienceType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery {
    public enum Language: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fr
        case id
        case it
        case ja
        case ms
        case ar
        case vi
        case en
        case ru
        case es
        case th
        case tr
        case hi
        case zh
        case de
        case ko
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fuzzMatch = "FUZZ_MATCH"
        case semanticRecommend = "SEMANTIC_RECOMMEND"
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery {
    public enum AudienceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case generalInterest = "GENERAL_INTEREST"
        case purchaseIntention = "PURCHASE_INTENTION"
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.Filtering.AudienceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENERAL_INTEREST": .generalInterest
            case "PURCHASE_INTENTION": .purchaseIntention
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generalInterest: "GENERAL_INTEREST"
        case .purchaseIntention: "PURCHASE_INTENTION"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.Filtering {
    public enum AudienceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generalInterest
        case purchaseIntention
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.KeywordQuery.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ar": .ar
            case "de": .de
            case "en": .en
            case "es": .es
            case "fr": .fr
            case "hi": .hi
            case "id": .id
            case "it": .it
            case "ja": .ja
            case "ko": .ko
            case "ms": .ms
            case "ru": .ru
            case "th": .th
            case "tr": .tr
            case "vi": .vi
            case "zh": .zh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ar: "ar"
        case .de: "de"
        case .en: "en"
        case .es: "es"
        case .fr: "fr"
        case .hi: "hi"
        case .id: "id"
        case .it: "it"
        case .ja: "ja"
        case .ko: "ko"
        case .ms: "ms"
        case .ru: "ru"
        case .th: "th"
        case .tr: "tr"
        case .vi: "vi"
        case .zh: "zh"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.KeywordQuery {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ar
        case de
        case en
        case es
        case fr
        case hi
        case id
        case it
        case ja
        case ko
        case ms
        case ru
        case th
        case tr
        case vi
        case zh
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var audienceType: TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.Filtering.AudienceType?

        public init(audienceType: TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.Filtering.AudienceType? = nil) {
            self.audienceType = audienceType
        }
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordQuery: Hashable, Sendable, JSON.Coded {
        public var keywordId: String
        public var language: TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.KeywordQuery.Language?

        public init(keywordId: String, language: TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.KeywordQuery.Language? = nil) {
            self.keywordId = keywordId
            self.language = language
        }
    }
}

extension TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var keywords: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(keywords: JSON? = nil, additional: [String: JSON] = [:]) {
            self.keywords = keywords
            self.additional = additional
        }
    }
}
