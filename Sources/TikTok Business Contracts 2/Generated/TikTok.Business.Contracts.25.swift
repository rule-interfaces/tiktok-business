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

extension TikTokBusinessContracts2.Creative {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SmartText: SmartText.Interface, Sendable {
        public protocol Interface {
            func generate(_ request: TikTokBusinessContracts2.Creative.SmartText.Request.Generate) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.SmartText.Reply.Generate
        }
    }
}

extension TikTokBusinessContracts2.Creative.SmartText: HTTP.Interface {}

extension TikTokBusinessContracts2.Creative.SmartText.Generate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/creative/smart_text/generate"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Creative.SmartText.Request.Generate.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Creative.SmartText.Reply.Generate.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Creative.SmartText.Reply.Generate.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Creative.SmartText {
    public enum Request {}
}

extension TikTokBusinessContracts2.Creative.SmartText.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        public var adgroupId: String
        public var advertiserId: String
        public var industryId: String?
        public var keywords: [String]?
        public var language: TikTokBusinessContracts2.Creative.SmartText.Request.Generate.Language?
        public var limit: Int64?
        public var paramType: TikTokBusinessContracts2.Creative.SmartText.Request.Generate.ParamType?

        public init(
            adgroupId: String,
            advertiserId: String,
            industryId: String? = nil,
            keywords: [String]? = nil,
            language: TikTokBusinessContracts2.Creative.SmartText.Request.Generate.Language? = nil,
            limit: Int64? = nil,
            paramType: TikTokBusinessContracts2.Creative.SmartText.Request.Generate.ParamType? = nil
        ) {
            self.adgroupId = adgroupId
            self.advertiserId = advertiserId
            self.industryId = industryId
            self.keywords = keywords
            self.language = language
            self.limit = limit
            self.paramType = paramType
        }
    }
}

extension TikTokBusinessContracts2.Creative.SmartText {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Creative.SmartText.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Creative.SmartText.Reply.Generate.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Creative.SmartText.Reply.Generate.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Creative.SmartText.Request.Generate.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EN": .en
            case "JA": .ja
            case "RU": .ru
            case "VI": .vi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .en: "EN"
        case .ja: "JA"
        case .ru: "RU"
        case .vi: "VI"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.SmartText.Request.Generate.ParamType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOMIZED": .customized
            case "RECOMMENDED": .recommended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customized: "CUSTOMIZED"
        case .recommended: "RECOMMENDED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.SmartText.Request.Generate {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case ja
        case ru
        case vi
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.SmartText.Request.Generate {
    public enum ParamType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customized
        case recommended
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.SmartText.Reply.Generate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var generateId: JSON?
        public var industryId: JSON?
        public var language: JSON?
        public var texts: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(generateId: JSON? = nil, industryId: JSON? = nil, language: JSON? = nil, texts: JSON? = nil, additional: [String: JSON] = [:]) {
            self.generateId = generateId
            self.industryId = industryId
            self.language = language
            self.texts = texts
            self.additional = additional
        }
    }
}
