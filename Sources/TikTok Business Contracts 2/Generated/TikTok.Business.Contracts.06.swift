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

extension TikTokBusinessContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blockedword: Blockedword.Interface, Sendable {
        public protocol Interface {
            var task: TikTokBusinessContracts2.Blockedword.Task { get }
            func check(_ query: TikTokBusinessContracts2.Blockedword.Request.CheckQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Reply.Check
            func create(_ request: TikTokBusinessContracts2.Blockedword.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Reply.Create
            func delete(_ request: TikTokBusinessContracts2.Blockedword.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Reply.Delete
            func list(_ query: TikTokBusinessContracts2.Blockedword.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Reply.List
            func update(_ request: TikTokBusinessContracts2.Blockedword.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.Blockedword: HTTP.Interface {}

extension TikTokBusinessContracts2.Blockedword.Check: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/blockedword/check"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Blockedword.Request.CheckQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Blockedword.Reply.Check.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Blockedword.Reply.Check.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Blockedword.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/blockedword/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Blockedword.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Blockedword.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Blockedword.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Blockedword.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/blockedword/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Blockedword.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Blockedword.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Blockedword.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Blockedword.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/blockedword/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Blockedword.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Blockedword.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Blockedword.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Blockedword.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/blockedword/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Blockedword.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Blockedword.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Blockedword.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Blockedword {
    public enum Request {}
}

extension TikTokBusinessContracts2.Blockedword.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CheckQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var blockedWords: JSON.Text<[String]>

        public init(advertiserId: String, blockedWords: JSON.Text<[String]>) {
            self.advertiserId = advertiserId
            self.blockedWords = blockedWords
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var blockedWords: [String]

        public init(advertiserId: String, blockedWords: [String]) {
            self.advertiserId = advertiserId
            self.blockedWords = blockedWords
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var blockedWords: [String]

        public init(advertiserId: String, blockedWords: [String]) {
            self.advertiserId = advertiserId
            self.blockedWords = blockedWords
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var pageInfo: JSON.Text<TikTokBusinessContracts2.Blockedword.Request.ListQuery.PageInfo>?

        public init(advertiserId: String, pageInfo: JSON.Text<TikTokBusinessContracts2.Blockedword.Request.ListQuery.PageInfo>? = nil) {
            self.advertiserId = advertiserId
            self.pageInfo = pageInfo
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var newWord: String
        public var oldWord: String

        public init(advertiserId: String, newWord: String, oldWord: String) {
            self.advertiserId = advertiserId
            self.newWord = newWord
            self.oldWord = oldWord
        }
    }
}

extension TikTokBusinessContracts2.Blockedword {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Blockedword.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Check: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Blockedword.Reply.Check.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Blockedword.Reply.Check.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts2.Blockedword.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts2.Blockedword.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Blockedword.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Blockedword.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts2.Blockedword.Reply.Check {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var results: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(results: JSON? = nil, additional: [String: JSON] = [:]) {
            self.results = results
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Request.ListQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageInfo: Hashable, Sendable, JSON.Coded {
        public var page: Int64?
        public var pageSize: Int64?

        public init(page: Int64? = nil, pageSize: Int64? = nil) {
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts2.Blockedword.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}
