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

extension TikTokBusinessContracts2.Comment {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Task: Task.Interface, Sendable {
        public protocol Interface {
            func check(_ query: TikTokBusinessContracts2.Comment.Task.Request.CheckQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Task.Reply.Check
            func create(_ request: TikTokBusinessContracts2.Comment.Task.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Task.Reply.Create
        }
    }
}

extension TikTokBusinessContracts2.Comment.Task: HTTP.Interface {}

extension TikTokBusinessContracts2.Comment.Task.Check: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/comment/task/check"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Comment.Task.Request.CheckQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Comment.Task.Reply.Check.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Comment.Task.Reply.Check.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Comment.Task.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/comment/task/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Comment.Task.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Comment.Task.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Comment.Task.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Comment.Task {
    public enum Request {}
}

extension TikTokBusinessContracts2.Comment.Task.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CheckQuery: Hashable, Sendable, Form.Coded {
        public var taskId: String
        public var advertiserId: String
        public var source: TikTokBusinessContracts2.Comment.Task.Request.CheckQuery.Source?

        public init(taskId: String, advertiserId: String, source: TikTokBusinessContracts2.Comment.Task.Request.CheckQuery.Source? = nil) {
            self.taskId = taskId
            self.advertiserId = advertiserId
            self.source = source
        }
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var endTime: String
        public let searchField: TikTokBusinessContracts2.Comment.Task.Request.Create.SearchField
        public var searchValue: String
        public var startTime: String
        public var commentIds: [String]?
        public var commentStatus: [TikTokBusinessContracts2.Comment.Task.Request.Create.CommentStatus]?
        public var commentType: [TikTokBusinessContracts2.Comment.Task.Request.Create.CommentType]?
        public var lang: TikTokBusinessContracts2.Comment.Task.Request.Create.Lang?
        public var sortField: TikTokBusinessContracts2.Comment.Task.Request.Create.SortField?
        public var sortType: TikTokBusinessContracts2.Comment.Task.Request.Create.SortType?

        public init(
            advertiserId: String,
            endTime: String,
            searchValue: String,
            startTime: String,
            commentIds: [String]? = nil,
            commentStatus: [TikTokBusinessContracts2.Comment.Task.Request.Create.CommentStatus]? = nil,
            commentType: [TikTokBusinessContracts2.Comment.Task.Request.Create.CommentType]? = nil,
            lang: TikTokBusinessContracts2.Comment.Task.Request.Create.Lang? = nil,
            sortField: TikTokBusinessContracts2.Comment.Task.Request.Create.SortField? = nil,
            sortType: TikTokBusinessContracts2.Comment.Task.Request.Create.SortType? = nil
        ) {
            self.advertiserId = advertiserId
            self.endTime = endTime
            self.searchValue = searchValue
            self.startTime = startTime
            self.commentIds = commentIds
            self.commentStatus = commentStatus
            self.commentType = commentType
            self.lang = lang
            self.sortField = sortField
            self.sortType = sortType
            self.searchField = .adgroupId
        }

        private init(
            advertiserId: String,
            endTime: String,
            searchField: TikTokBusinessContracts2.Comment.Task.Request.Create.SearchField,
            searchValue: String,
            startTime: String,
            commentIds: [String]?,
            commentStatus: [TikTokBusinessContracts2.Comment.Task.Request.Create.CommentStatus]?,
            commentType: [TikTokBusinessContracts2.Comment.Task.Request.Create.CommentType]?,
            lang: TikTokBusinessContracts2.Comment.Task.Request.Create.Lang?,
            sortField: TikTokBusinessContracts2.Comment.Task.Request.Create.SortField?,
            sortType: TikTokBusinessContracts2.Comment.Task.Request.Create.SortType?
        ) {
            self.advertiserId = advertiserId
            self.endTime = endTime
            self.searchField = searchField
            self.searchValue = searchValue
            self.startTime = startTime
            self.commentIds = commentIds
            self.commentStatus = commentStatus
            self.commentType = commentType
            self.lang = lang
            self.sortField = sortField
            self.sortType = sortType
        }
    }
}

extension TikTokBusinessContracts2.Comment.Task {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Comment.Task.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Check: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Comment.Task.Reply.Check.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Comment.Task.Reply.Check.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Comment.Task.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Comment.Task.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Comment.Task.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request.CheckQuery.Source {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Comment.Task.Request.CheckQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bidding = "BIDDING"
        case brand = "BRAND"
    }
}

extension TikTokBusinessContracts2.Comment.Task.Reply.Check {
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

extension TikTokBusinessContracts2.Comment.Task.Request.Create.CommentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "HIDDEN": .hidden
            case "PUBLIC": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .hidden: "HIDDEN"
        case .`public`: "PUBLIC"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request.Create.CommentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "COMMENT": .comment
            case "REPLY": .reply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .comment: "COMMENT"
        case .reply: "REPLY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request.Create.Lang {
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

extension TikTokBusinessContracts2.Comment.Task.Request.Create.SearchField {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Comment.Task.Request.Create.SortField {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATE_TIME": .createTime
            case "LIKES": .likes
            case "REPLIES": .replies
            case "SMART": .smart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .createTime: "CREATE_TIME"
        case .likes: "LIKES"
        case .replies: "REPLIES"
        case .smart: "SMART"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request.Create.SortType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASC": .asc
            case "DESC": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "ASC"
        case .desc: "DESC"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request.Create {
    public enum CommentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case hidden
        case `public`
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request.Create {
    public enum CommentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case comment
        case reply
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request.Create {
    public enum Lang: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case ja
        case zh
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request.Create {
    public enum SearchField: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adgroupId = "ADGROUP_ID"
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request.Create {
    public enum SortField: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case createTime
        case likes
        case replies
        case smart
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Task.Request.Create {
    public enum SortType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Task.Reply.Create {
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
