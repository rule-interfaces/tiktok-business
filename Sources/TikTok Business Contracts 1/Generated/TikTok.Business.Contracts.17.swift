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

extension TikTokBusinessContracts1.Bc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AssetGroup: AssetGroup.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TikTokBusinessContracts1.Bc.AssetGroup.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.AssetGroup.Reply.Create
            func delete(_ request: TikTokBusinessContracts1.Bc.AssetGroup.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.AssetGroup.Reply.Delete
            func get(_ query: TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.AssetGroup.Reply.Get
            func list(_ query: TikTokBusinessContracts1.Bc.AssetGroup.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.AssetGroup.Reply.List
            func update(_ request: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.AssetGroup.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.AssetGroup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/asset_group/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.AssetGroup.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.AssetGroup.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/asset_group/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.AssetGroup.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.AssetGroup.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.AssetGroup.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/asset_group/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.AssetGroup.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.AssetGroup.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/asset_group/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.AssetGroup.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.AssetGroup.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.AssetGroup.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/asset_group/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.AssetGroup.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.AssetGroup.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var assetGroupName: String
        public var assets: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Assets]
        public var bcId: String
        public var members: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Members]

        public init(
            assetGroupName: String,
            assets: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Assets],
            bcId: String,
            members: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Members]
        ) {
            self.assetGroupName = assetGroupName
            self.assets = assets
            self.bcId = bcId
            self.members = members
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var assetGroupIds: [String]
        public var bcId: String

        public init(assetGroupIds: [String], bcId: String) {
            self.assetGroupIds = assetGroupIds
            self.bcId = bcId
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var assetGroupId: String
        public var queryEntity: TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery.QueryEntity
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            bcId: String,
            assetGroupId: String,
            queryEntity: TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery.QueryEntity,
            filtering: JSON.Text<TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.bcId = bcId
            self.assetGroupId = assetGroupId
            self.queryEntity = queryEntity
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.AssetGroup.Request.ListQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(bcId: String, filtering: JSON.Text<TikTokBusinessContracts1.Bc.AssetGroup.Request.ListQuery.Filtering>? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.bcId = bcId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var assetGroupId: String
        public var bcId: String
        public var updateEntity: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.UpdateEntity
        public var action: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Action?
        public var assetGroupName: String?
        public var assets: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Assets]?
        public var members: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Members]?

        public init(
            assetGroupId: String,
            bcId: String,
            updateEntity: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.UpdateEntity,
            action: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Action? = nil,
            assetGroupName: String? = nil,
            assets: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Assets]? = nil,
            members: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Members]? = nil
        ) {
            self.assetGroupId = assetGroupId
            self.bcId = bcId
            self.updateEntity = updateEntity
            self.action = action
            self.assetGroupName = assetGroupName
            self.assets = assets
            self.members = members
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.AssetGroup.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.AssetGroup.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Reply {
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

extension TikTokBusinessContracts1.Bc.AssetGroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.AssetGroup.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.AssetGroup.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.AssetGroup.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.AssetGroup.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Reply {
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

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Assets.AssetType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Assets {
    public enum AssetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advertiser = "ADVERTISER"
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Members.AssetRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADVERTISER_ROLE_ADMIN": .advertiserRoleAdmin
            case "ADVERTISER_ROLE_ANALYST": .advertiserRoleAnalyst
            case "ADVERTISER_ROLE_OPERATOR": .advertiserRoleOperator
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advertiserRoleAdmin: "ADVERTISER_ROLE_ADMIN"
        case .advertiserRoleAnalyst: "ADVERTISER_ROLE_ANALYST"
        case .advertiserRoleOperator: "ADVERTISER_ROLE_OPERATOR"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Members {
    public enum AssetRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiserRoleAdmin
        case advertiserRoleAnalyst
        case advertiserRoleOperator
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assets: Hashable, Sendable, JSON.Coded {
        public var assetId: String
        @Absent(TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Assets.AssetType.advertiser)
        public let assetType: TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Assets.AssetType

        public init(assetId: String) {
            self.assetId = assetId
            self.assetType = .advertiser
        }

        private init(assetId: String, assetType: TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Assets.AssetType) {
            self.assetId = assetId
            self.assetType = assetType
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var memberId: String
        public var assetRoles: [String: TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Members.AssetRoles]?

        public init(memberId: String, assetRoles: [String: TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Members.AssetRoles]? = nil) {
            self.memberId = memberId
            self.assetRoles = assetRoles
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var assetGroupId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(assetGroupId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.assetGroupId = assetGroupId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery.QueryEntity {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery {
    public enum QueryEntity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asset = "ASSET"
        case member = "MEMBER"
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var keyword: String

        public init(keyword: String) {
            self.keyword = keyword
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var assetGroup: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(assetGroup: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.assetGroup = assetGroup
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.ListQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var keyword: String

        public init(keyword: String) {
            self.keyword = keyword
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var assetGroups: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(assetGroups: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.assetGroups = assetGroups
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "DELETE": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .delete: "DELETE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Assets.AssetType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Assets {
    public enum AssetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advertiser = "ADVERTISER"
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Members.AssetRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADVERTISER_ROLE_ADMIN": .advertiserRoleAdmin
            case "ADVERTISER_ROLE_ANALYST": .advertiserRoleAnalyst
            case "ADVERTISER_ROLE_OPERATOR": .advertiserRoleOperator
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advertiserRoleAdmin: "ADVERTISER_ROLE_ADMIN"
        case .advertiserRoleAnalyst: "ADVERTISER_ROLE_ANALYST"
        case .advertiserRoleOperator: "ADVERTISER_ROLE_OPERATOR"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Members {
    public enum AssetRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiserRoleAdmin
        case advertiserRoleAnalyst
        case advertiserRoleOperator
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.UpdateEntity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASSET": .asset
            case "MEMBER": .member
            case "NAME": .name
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asset: "ASSET"
        case .member: "MEMBER"
        case .name: "NAME"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Update {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case delete
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assets: Hashable, Sendable, JSON.Coded {
        public var assetId: String
        @Absent(TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Assets.AssetType.advertiser)
        public let assetType: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Assets.AssetType

        public init(assetId: String) {
            self.assetId = assetId
            self.assetType = .advertiser
        }

        private init(assetId: String, assetType: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Assets.AssetType) {
            self.assetId = assetId
            self.assetType = assetType
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var memberId: String
        public var assetRoles: [String: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Members.AssetRoles]?

        public init(memberId: String, assetRoles: [String: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Members.AssetRoles]? = nil) {
            self.memberId = memberId
            self.assetRoles = assetRoles
        }
    }
}

extension TikTokBusinessContracts1.Bc.AssetGroup.Request.Update {
    public enum UpdateEntity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asset
        case member
        case name
        case other(String)
    }
}
