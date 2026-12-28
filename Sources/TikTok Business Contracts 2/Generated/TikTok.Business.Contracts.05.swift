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

extension TikTokBusinessContracts2.Blockedword {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Task: Task.Interface, Sendable {
        public protocol Interface {
            func check(_ query: TikTokBusinessContracts2.Blockedword.Task.Request.CheckQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Task.Reply.Check
            func create(_ request: TikTokBusinessContracts2.Blockedword.Task.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Task.Reply.Create
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Task: HTTP.Interface {}

extension TikTokBusinessContracts2.Blockedword.Task.Check: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/blockedword/task/check"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Blockedword.Task.Request.CheckQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Blockedword.Task.Reply.Check.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Blockedword.Task.Reply.Check.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Blockedword.Task.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/blockedword/task/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Blockedword.Task.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Blockedword.Task.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Blockedword.Task.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Blockedword.Task {
    public enum Request {}
}

extension TikTokBusinessContracts2.Blockedword.Task.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CheckQuery: Hashable, Sendable, Form.Coded {
        public var taskId: String
        public var advertiserId: String

        public init(taskId: String, advertiserId: String) {
            self.taskId = taskId
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Task.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var blockedWords: [String]?
        public var lang: TikTokBusinessContracts2.Blockedword.Task.Request.Create.Lang?

        public init(advertiserId: String, blockedWords: [String]? = nil, lang: TikTokBusinessContracts2.Blockedword.Task.Request.Create.Lang? = nil) {
            self.advertiserId = advertiserId
            self.blockedWords = blockedWords
            self.lang = lang
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Task {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Blockedword.Task.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Check: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Blockedword.Task.Reply.Check.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Blockedword.Task.Reply.Check.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Task.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Blockedword.Task.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Blockedword.Task.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Task.Reply.Check {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var status: JSON?
        public var taskId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(status: JSON? = nil, taskId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.status = status
            self.taskId = taskId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Task.Request.Create.Lang {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EN": .en
            case "JA": .ja
            case "ZH": .zh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .en: "EN"
        case .ja: "JA"
        case .zh: "ZH"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Task.Request.Create {
    public enum Lang: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case ja
        case zh
        case other(String)
    }
}

extension TikTokBusinessContracts2.Blockedword.Task.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var taskId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(taskId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.taskId = taskId
            self.additional = additional
        }
    }
}
