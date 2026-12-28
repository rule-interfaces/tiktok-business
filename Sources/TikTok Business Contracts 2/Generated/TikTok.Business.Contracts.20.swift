import Coder_Macros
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
    public struct Comment: Comment.Interface, Sendable {
        public protocol Interface {
            var status: TikTokBusinessContracts2.Comment.Status { get }
            var task: TikTokBusinessContracts2.Comment.Task { get }
            func delete(_ request: TikTokBusinessContracts2.Comment.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Reply.Delete
            func list(_ query: TikTokBusinessContracts2.Comment.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Reply.List
            func post(_ request: TikTokBusinessContracts2.Comment.Request.Post) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Reply.Post
            func reference(_ query: TikTokBusinessContracts2.Comment.Request.ReferenceQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Reply.Reference
        }
    }
}

extension TikTokBusinessContracts2.Comment: HTTP.Interface {}

extension TikTokBusinessContracts2.Comment.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/comment/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Comment.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Comment.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Comment.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Comment.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/comment/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Comment.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Comment.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Comment.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Comment.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/comment/post"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Comment.Request.Post.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Comment.Reply.Post.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Comment.Reply.Post.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Comment.Reference: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/comment/reference"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Comment.Request.ReferenceQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Comment.Reply.Reference.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Comment.Reply.Reference.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Comment {
    public enum Request {}
}

extension TikTokBusinessContracts2.Comment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var adId: String
        public var advertiserId: String
        public var commentId: String
        public var identityId: String
        public var identityType: TikTokBusinessContracts2.Comment.Request.Delete.IdentityType
        public var tiktokItemId: String

        public init(adId: String, advertiserId: String, commentId: String, identityId: String, identityType: TikTokBusinessContracts2.Comment.Request.Delete.IdentityType, tiktokItemId: String) {
            self.adId = adId
            self.advertiserId = advertiserId
            self.commentId = commentId
            self.identityId = identityId
            self.identityType = identityType
            self.tiktokItemId = tiktokItemId
        }
    }
}

extension TikTokBusinessContracts2.Comment.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var startTime: String
        public var endTime: String
        public let searchField: TikTokBusinessContracts2.Comment.Request.ListQuery.SearchField
        public var searchValue: String
        public var sortField: TikTokBusinessContracts2.Comment.Request.ListQuery.SortField?
        public var sortType: TikTokBusinessContracts2.Comment.Request.ListQuery.SortType?
        public var page: Int64?
        public var pageSize: Int64?
        public var commentType: JSON.Text<[TikTokBusinessContracts2.Comment.Request.ListQuery.CommentType]>?
        public var commentStatus: JSON.Text<[TikTokBusinessContracts2.Comment.Request.ListQuery.CommentStatus]>?

        public init(
            advertiserId: String,
            startTime: String,
            endTime: String,
            searchValue: String,
            sortField: TikTokBusinessContracts2.Comment.Request.ListQuery.SortField? = nil,
            sortType: TikTokBusinessContracts2.Comment.Request.ListQuery.SortType? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            commentType: JSON.Text<[TikTokBusinessContracts2.Comment.Request.ListQuery.CommentType]>? = nil,
            commentStatus: JSON.Text<[TikTokBusinessContracts2.Comment.Request.ListQuery.CommentStatus]>? = nil
        ) {
            self.advertiserId = advertiserId
            self.startTime = startTime
            self.endTime = endTime
            self.searchValue = searchValue
            self.sortField = sortField
            self.sortType = sortType
            self.page = page
            self.pageSize = pageSize
            self.commentType = commentType
            self.commentStatus = commentStatus
            self.searchField = .adgroupId
        }

        private init(
            advertiserId: String,
            startTime: String,
            endTime: String,
            searchField: TikTokBusinessContracts2.Comment.Request.ListQuery.SearchField,
            searchValue: String,
            sortField: TikTokBusinessContracts2.Comment.Request.ListQuery.SortField?,
            sortType: TikTokBusinessContracts2.Comment.Request.ListQuery.SortType?,
            page: Int64?,
            pageSize: Int64?,
            commentType: JSON.Text<[TikTokBusinessContracts2.Comment.Request.ListQuery.CommentType]>?,
            commentStatus: JSON.Text<[TikTokBusinessContracts2.Comment.Request.ListQuery.CommentStatus]>?
        ) {
            self.advertiserId = advertiserId
            self.startTime = startTime
            self.endTime = endTime
            self.searchField = searchField
            self.searchValue = searchValue
            self.sortField = sortField
            self.sortType = sortType
            self.page = page
            self.pageSize = pageSize
            self.commentType = commentType
            self.commentStatus = commentStatus
        }
    }
}

extension TikTokBusinessContracts2.Comment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var adId: String
        public var advertiserId: String
        public var commentId: String
        public var commentType: TikTokBusinessContracts2.Comment.Request.Post.CommentType
        public var identityId: String
        public var identityType: TikTokBusinessContracts2.Comment.Request.Post.IdentityType
        public var text: String
        public var tiktokItemId: String

        public init(
            adId: String,
            advertiserId: String,
            commentId: String,
            commentType: TikTokBusinessContracts2.Comment.Request.Post.CommentType,
            identityId: String,
            identityType: TikTokBusinessContracts2.Comment.Request.Post.IdentityType,
            text: String,
            tiktokItemId: String
        ) {
            self.adId = adId
            self.advertiserId = advertiserId
            self.commentId = commentId
            self.commentType = commentType
            self.identityId = identityId
            self.identityType = identityType
            self.text = text
            self.tiktokItemId = tiktokItemId
        }
    }
}

extension TikTokBusinessContracts2.Comment.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReferenceQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var commentId: String
        public var commentType: TikTokBusinessContracts2.Comment.Request.ReferenceQuery.CommentType
        @Absent(TikTokBusinessContracts2.Comment.Request.ReferenceQuery.App.tiktok)
        public let app: TikTokBusinessContracts2.Comment.Request.ReferenceQuery.App
        public var originalCommentId: String?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            advertiserId: String,
            commentId: String,
            commentType: TikTokBusinessContracts2.Comment.Request.ReferenceQuery.CommentType,
            originalCommentId: String? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.advertiserId = advertiserId
            self.commentId = commentId
            self.commentType = commentType
            self.originalCommentId = originalCommentId
            self.page = page
            self.pageSize = pageSize
            self.app = .tiktok
        }

        private init(
            advertiserId: String,
            commentId: String,
            commentType: TikTokBusinessContracts2.Comment.Request.ReferenceQuery.CommentType,
            app: TikTokBusinessContracts2.Comment.Request.ReferenceQuery.App,
            originalCommentId: String?,
            page: Int64?,
            pageSize: Int64?
        ) {
            self.advertiserId = advertiserId
            self.commentId = commentId
            self.commentType = commentType
            self.app = app
            self.originalCommentId = originalCommentId
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts2.Comment {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Comment.Reply {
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

extension TikTokBusinessContracts2.Comment.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Comment.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Comment.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Comment.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Comment.Reply.Post.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Comment.Reply.Post.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Comment.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Comment.Reply.Reference.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Comment.Reply.Reference.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Comment.Request.Delete.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "CUSTOMIZED_USER": .customizedUser
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .customizedUser: "CUSTOMIZED_USER"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Comment.Request.Delete {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case customizedUser
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Comment.Request.ListQuery.SortType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Comment.Request.ListQuery.CommentType {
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

extension TikTokBusinessContracts2.Comment.Request.ListQuery.CommentStatus {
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

extension TikTokBusinessContracts2.Comment.Request.ListQuery.SearchField {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Comment.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createTime = "CREATE_TIME"
        case likes = "LIKES"
        case replies = "REPLIES"
        case smart = "SMART"
    }
}

extension TikTokBusinessContracts2.Comment.Request.ListQuery {
    public enum SortType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TikTokBusinessContracts2.Comment.Request.ListQuery {
    public enum CommentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case comment
        case reply
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Request.ListQuery {
    public enum CommentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case hidden
        case `public`
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Request.ListQuery {
    public enum SearchField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adgroupId = "ADGROUP_ID"
    }
}

extension TikTokBusinessContracts2.Comment.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var comments: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(comments: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.comments = comments
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Comment.Request.Post.CommentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST": .post
            case "REPLY": .reply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "POST"
        case .reply: "REPLY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Comment.Request.Post.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "CUSTOMIZED_USER": .customizedUser
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .customizedUser: "CUSTOMIZED_USER"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Comment.Request.Post {
    public enum CommentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case reply
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Request.Post {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case customizedUser
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Reply.Post {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var comment: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(comment: JSON? = nil, additional: [String: JSON] = [:]) {
            self.comment = comment
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Comment.Request.ReferenceQuery.CommentType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Comment.Request.ReferenceQuery.App {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Comment.Request.ReferenceQuery {
    public enum CommentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case comment = "COMMENT"
        case reply = "REPLY"
    }
}

extension TikTokBusinessContracts2.Comment.Request.ReferenceQuery {
    public enum App: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tiktok = "TIKTOK"
    }
}

extension TikTokBusinessContracts2.Comment.Reply.Reference {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var comments: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(comments: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.comments = comments
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}
