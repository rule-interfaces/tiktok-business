public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension TikTokBusinessContracts1.Bc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Member: Member.Interface, Sendable {
        public protocol Interface {
            func assign(_ request: TikTokBusinessContracts1.Bc.Member.Request.Assign) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Member.Reply.Assign
            func delete(_ request: TikTokBusinessContracts1.Bc.Member.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Member.Reply.Delete
            func get(_ query: TikTokBusinessContracts1.Bc.Member.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Member.Reply.Get
            func invite(_ request: TikTokBusinessContracts1.Bc.Member.Request.Invite) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Member.Reply.Invite
            func update(_ request: TikTokBusinessContracts1.Bc.Member.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Member.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Member.Assign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/member/assign"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Member.Request.Assign.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Member.Reply.Assign.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Member.Reply.Assign.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Member.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/member/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Member.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Member.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Member.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Member.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/member/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Member.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Member.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Member.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Member.Invite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/member/invite"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Member.Request.Invite.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Member.Reply.Invite.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Member.Reply.Invite.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Member.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/member/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Member.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Member.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Member.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Member {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Member.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assign: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var targetChildBcId: String
        public var users: [TikTokBusinessContracts1.Bc.Member.Request.Assign.Users]

        public init(bcId: String, targetChildBcId: String, users: [TikTokBusinessContracts1.Bc.Member.Request.Assign.Users]) {
            self.bcId = bcId
            self.targetChildBcId = targetChildBcId
            self.users = users
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var childBcId: String?
        public var userEmail: Coder::Coder.Text<Email::Email.Address>?
        public var userId: String?

        public init(bcId: String, childBcId: String? = nil, userEmail: Coder::Coder.Text<Email::Email.Address>? = nil, userId: String? = nil) {
            self.bcId = bcId
            self.childBcId = childBcId
            self.userEmail = userEmail
            self.userId = userId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var childBcId: String?
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(bcId: String, childBcId: String? = nil, filtering: JSON.Text<TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering>? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.bcId = bcId
            self.childBcId = childBcId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public var assetIds: [String]
        @Absent(TikTokBusinessContracts1.Bc.Member.Request.Invite.AssetType.advertiser)
        public let assetType: TikTokBusinessContracts1.Bc.Member.Request.Invite.AssetType
        public var bcId: String
        public var emails: [Coder::Coder.Text<Email::Email.Address>]
        public var advertiserRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.AdvertiserRole?
        public var extUserRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.ExtUserRole?
        public var userRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.UserRole?

        public init(
            assetIds: [String],
            bcId: String,
            emails: [Coder::Coder.Text<Email::Email.Address>],
            advertiserRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.AdvertiserRole? = nil,
            extUserRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.ExtUserRole? = nil,
            userRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.UserRole? = nil
        ) {
            self.assetIds = assetIds
            self.bcId = bcId
            self.emails = emails
            self.advertiserRole = advertiserRole
            self.extUserRole = extUserRole
            self.userRole = userRole
            self.assetType = .advertiser
        }

        private init(
            assetIds: [String],
            assetType: TikTokBusinessContracts1.Bc.Member.Request.Invite.AssetType,
            bcId: String,
            emails: [Coder::Coder.Text<Email::Email.Address>],
            advertiserRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.AdvertiserRole?,
            extUserRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.ExtUserRole?,
            userRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.UserRole?
        ) {
            self.assetIds = assetIds
            self.assetType = assetType
            self.bcId = bcId
            self.emails = emails
            self.advertiserRole = advertiserRole
            self.extUserRole = extUserRole
            self.userRole = userRole
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var userId: String
        public var childBcId: String?
        public var extUserRole: TikTokBusinessContracts1.Bc.Member.Request.Update.ExtUserRole?
        public var userName: String?
        public var userRole: TikTokBusinessContracts1.Bc.Member.Request.Update.UserRole?

        public init(
            bcId: String,
            userId: String,
            childBcId: String? = nil,
            extUserRole: TikTokBusinessContracts1.Bc.Member.Request.Update.ExtUserRole? = nil,
            userName: String? = nil,
            userRole: TikTokBusinessContracts1.Bc.Member.Request.Update.UserRole? = nil
        ) {
            self.bcId = bcId
            self.userId = userId
            self.childBcId = childBcId
            self.extUserRole = extUserRole
            self.userName = userName
            self.userRole = userRole
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Member.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assign: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Bc.Member.Reply {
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

extension TikTokBusinessContracts1.Bc.Member.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Member.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Member.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Bc.Member.Reply {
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

extension TikTokBusinessContracts1.Bc.Member.Request.Assign.Users.ExtUserRole.FinanceRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANALYST": .analyst
            case "MANAGER": .manager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .analyst: "ANALYST"
        case .manager: "MANAGER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Assign.Users.ExtUserRole {
    public enum FinanceRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case analyst
        case manager
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Assign.Users.UserRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "STANDARD": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .standard: "STANDARD"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Assign.Users {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtUserRole: Hashable, Sendable, JSON.Coded {
        public var financeRole: TikTokBusinessContracts1.Bc.Member.Request.Assign.Users.ExtUserRole.FinanceRole?

        public init(financeRole: TikTokBusinessContracts1.Bc.Member.Request.Assign.Users.ExtUserRole.FinanceRole? = nil) {
            self.financeRole = financeRole
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Assign.Users {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case standard
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Assign {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var sourceChildBcId: String
        public var userId: String
        public var extUserRole: TikTokBusinessContracts1.Bc.Member.Request.Assign.Users.ExtUserRole?
        public var userRole: TikTokBusinessContracts1.Bc.Member.Request.Assign.Users.UserRole?

        public init(
            sourceChildBcId: String,
            userId: String,
            extUserRole: TikTokBusinessContracts1.Bc.Member.Request.Assign.Users.ExtUserRole? = nil,
            userRole: TikTokBusinessContracts1.Bc.Member.Request.Assign.Users.UserRole? = nil
        ) {
            self.sourceChildBcId = sourceChildBcId
            self.userId = userId
            self.extUserRole = extUserRole
            self.userRole = userRole
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering.RelationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOUND": .bound
            case "PENDING": .pending
            case "REJECTED": .rejected
            case "UNBOUND": .unbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bound: "BOUND"
        case .pending: "PENDING"
        case .rejected: "REJECTED"
        case .unbound: "UNBOUND"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering.UserRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "STANDARD": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .standard: "STANDARD"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering {
    public enum RelationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bound
        case pending
        case rejected
        case unbound
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case standard
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var keyword: String?
        public var relationStatus: TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering.RelationStatus?
        public var userRole: TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering.UserRole?

        public init(
            keyword: String? = nil,
            relationStatus: TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering.RelationStatus? = nil,
            userRole: TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering.UserRole? = nil
        ) {
            self.keyword = keyword
            self.relationStatus = relationStatus
            self.userRole = userRole
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Reply.Get {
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

extension TikTokBusinessContracts1.Bc.Member.Request.Invite.AdvertiserRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "ANALYST": .analyst
            case "OPERATOR": .`operator`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .analyst: "ANALYST"
        case .`operator`: "OPERATOR"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Invite.AssetType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Invite.ExtUserRole.FinanceRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANALYST": .analyst
            case "MANAGER": .manager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .analyst: "ANALYST"
        case .manager: "MANAGER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Invite.ExtUserRole {
    public enum FinanceRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case analyst
        case manager
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Invite.UserRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "STANDARD": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .standard: "STANDARD"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Invite {
    public enum AdvertiserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case analyst
        case `operator`
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Invite {
    public enum AssetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advertiser = "ADVERTISER"
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Invite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtUserRole: Hashable, Sendable, JSON.Coded {
        public var financeRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.ExtUserRole.FinanceRole?

        public init(financeRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.ExtUserRole.FinanceRole? = nil) {
            self.financeRole = financeRole
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Invite {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case standard
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Update.ExtUserRole.FinanceRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANALYST": .analyst
            case "MANAGER": .manager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .analyst: "ANALYST"
        case .manager: "MANAGER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Update.ExtUserRole {
    public enum FinanceRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case analyst
        case manager
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Update.UserRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "STANDARD": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .standard: "STANDARD"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtUserRole: Hashable, Sendable, JSON.Coded {
        public var financeRole: TikTokBusinessContracts1.Bc.Member.Request.Update.ExtUserRole.FinanceRole?

        public init(financeRole: TikTokBusinessContracts1.Bc.Member.Request.Update.ExtUserRole.FinanceRole? = nil) {
            self.financeRole = financeRole
        }
    }
}

extension TikTokBusinessContracts1.Bc.Member.Request.Update {
    public enum UserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case standard
        case other(String)
    }
}
