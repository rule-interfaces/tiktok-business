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
    public struct Term: Term.Interface, Sendable {
        public protocol Interface {
            func check(_ query: TikTokBusinessContracts3.Term.Request.CheckQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Term.Reply.Check
            func confirm(_ request: TikTokBusinessContracts3.Term.Request.Confirm) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Term.Reply.Confirm
            func get(_ query: TikTokBusinessContracts3.Term.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Term.Reply.Get
        }
    }
}

extension TikTokBusinessContracts3.Term: HTTP.Interface {}

extension TikTokBusinessContracts3.Term.Check: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/term/check"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.Term.Request.CheckQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Term.Reply.Check.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Term.Reply.Check.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Term.Confirm: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/term/confirm"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.Term.Request.Confirm.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Term.Reply.Confirm.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Term.Reply.Confirm.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Term.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/term/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.Term.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Term.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Term.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Term {
    public enum Request {}
}

extension TikTokBusinessContracts3.Term.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CheckQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var termType: TikTokBusinessContracts3.Term.Request.CheckQuery.TermType

        public init(advertiserId: String, termType: TikTokBusinessContracts3.Term.Request.CheckQuery.TermType) {
            self.advertiserId = advertiserId
            self.termType = termType
        }
    }
}

extension TikTokBusinessContracts3.Term.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Confirm: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var termType: TikTokBusinessContracts3.Term.Request.Confirm.TermType

        public init(advertiserId: String, termType: TikTokBusinessContracts3.Term.Request.Confirm.TermType) {
            self.advertiserId = advertiserId
            self.termType = termType
        }
    }
}

extension TikTokBusinessContracts3.Term.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var termType: TikTokBusinessContracts3.Term.Request.GetQuery.TermType
        public var lang: TikTokBusinessContracts3.Term.Request.GetQuery.Lang?

        public init(advertiserId: String, termType: TikTokBusinessContracts3.Term.Request.GetQuery.TermType, lang: TikTokBusinessContracts3.Term.Request.GetQuery.Lang? = nil) {
            self.advertiserId = advertiserId
            self.termType = termType
            self.lang = lang
        }
    }
}

extension TikTokBusinessContracts3.Term {
    public enum Reply {}
}

extension TikTokBusinessContracts3.Term.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Check: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Term.Reply.Check.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Term.Reply.Check.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Term.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Confirm: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts3.Term.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Term.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Term.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Term.Request.CheckQuery.TermType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Term.Request.CheckQuery {
    public enum TermType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case instantPage = "InstantPage"
        case leadAds = "LeadAds"
        case pixel = "Pixel"
        case reachFrequency = "ReachFrequency"
    }
}

extension TikTokBusinessContracts3.Term.Reply.Check {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var confirmed: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(confirmed: JSON? = nil, additional: [String: JSON] = [:]) {
            self.confirmed = confirmed
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.Term.Request.Confirm.TermType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InstantPage": .instantPage
            case "LeadAds": .leadAds
            case "Pixel": .pixel
            case "ReachFrequency": .reachFrequency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instantPage: "InstantPage"
        case .leadAds: "LeadAds"
        case .pixel: "Pixel"
        case .reachFrequency: "ReachFrequency"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.Term.Request.Confirm {
    public enum TermType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instantPage
        case leadAds
        case pixel
        case reachFrequency
        case other(String)
    }
}

extension TikTokBusinessContracts3.Term.Request.GetQuery.TermType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Term.Request.GetQuery.Lang {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Term.Request.GetQuery {
    public enum TermType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case instantPage = "InstantPage"
        case leadAds = "LeadAds"
        case pixel = "Pixel"
        case reachFrequency = "ReachFrequency"
    }
}

extension TikTokBusinessContracts3.Term.Request.GetQuery {
    public enum Lang: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case en = "EN"
        case ja = "JA"
        case zh = "ZH"
    }
}

extension TikTokBusinessContracts3.Term.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var terms: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(terms: JSON? = nil, additional: [String: JSON] = [:]) {
            self.terms = terms
            self.additional = additional
        }
    }
}
