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

extension TikTokBusinessContracts1.Bc.Asset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: TikTokBusinessContracts1.Bc.Asset.Admin.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Delete
            func get(_ query: TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/asset/admin/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Asset.Admin.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/asset/admin/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var assetIds: [String]
        public var assetType: TikTokBusinessContracts1.Bc.Asset.Admin.Request.Delete.AssetType
        public var bcId: String
        public var childBcId: String?

        public init(assetIds: [String], assetType: TikTokBusinessContracts1.Bc.Asset.Admin.Request.Delete.AssetType, bcId: String, childBcId: String? = nil) {
            self.assetIds = assetIds
            self.assetType = assetType
            self.bcId = bcId
            self.childBcId = childBcId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var assetType: TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.AssetType
        public var childBcId: String?
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            bcId: String,
            assetType: TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.AssetType,
            childBcId: String? = nil,
            filtering: JSON.Text<TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.bcId = bcId
            self.assetType = assetType
            self.childBcId = childBcId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Reply {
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

extension TikTokBusinessContracts1.Bc.Asset.Admin.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.Delete.AssetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADVERTISER": .advertiser
            case "CATALOG": .catalog
            case "DOMAIN": .domain
            case "LEAD": .lead
            case "PIXEL": .pixel
            case "STOREFRONT": .storefront
            case "TIKTOK_SHOP": .tiktokShop
            case "TT_ACCOUNT": .ttAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advertiser: "ADVERTISER"
        case .catalog: "CATALOG"
        case .domain: "DOMAIN"
        case .lead: "LEAD"
        case .pixel: "PIXEL"
        case .storefront: "STOREFRONT"
        case .tiktokShop: "TIKTOK_SHOP"
        case .ttAccount: "TT_ACCOUNT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.Delete {
    public enum AssetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiser
        case catalog
        case domain
        case lead
        case pixel
        case storefront
        case tiktokShop
        case ttAccount
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.AssetType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering.AdvertiserShowStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHOW_ACCOUNT_STATUS_APPROVED": .showAccountStatusApproved
            case "SHOW_ACCOUNT_STATUS_IN_REVIEW": .showAccountStatusInReview
            case "SHOW_ACCOUNT_STATUS_NOT_APPROVED": .showAccountStatusNotApproved
            case "SHOW_ACCOUNT_STATUS_PUNISHED": .showAccountStatusPunished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .showAccountStatusApproved: "SHOW_ACCOUNT_STATUS_APPROVED"
        case .showAccountStatusInReview: "SHOW_ACCOUNT_STATUS_IN_REVIEW"
        case .showAccountStatusNotApproved: "SHOW_ACCOUNT_STATUS_NOT_APPROVED"
        case .showAccountStatusPunished: "SHOW_ACCOUNT_STATUS_PUNISHED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering.RelationStatus {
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

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering.RelationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OWNER_BC": .ownerBc
            case "OWNER_INDIVIDUAL": .ownerIndividual
            case "OWNER_PARTNER": .ownerPartner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ownerBc: "OWNER_BC"
        case .ownerIndividual: "OWNER_INDIVIDUAL"
        case .ownerPartner: "OWNER_PARTNER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering {
    public enum AdvertiserShowStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case showAccountStatusApproved
        case showAccountStatusInReview
        case showAccountStatusNotApproved
        case showAccountStatusPunished
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering {
    public enum RelationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bound
        case pending
        case rejected
        case unbound
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering {
    public enum RelationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ownerBc
        case ownerIndividual
        case ownerPartner
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery {
    public enum AssetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case advertiser = "ADVERTISER"
        case catalog = "CATALOG"
        case lead = "LEAD"
        case pixel = "PIXEL"
        case storefront = "STOREFRONT"
        case tiktokShop = "TIKTOK_SHOP"
        case ttAccount = "TT_ACCOUNT"
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var advertiserShowStatus: TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering.AdvertiserShowStatus?
        public var keyword: String?
        public var relationStatus: TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering.RelationStatus?
        public var relationType: TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering.RelationType?

        public init(
            advertiserShowStatus: TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering.AdvertiserShowStatus? = nil,
            keyword: String? = nil,
            relationStatus: TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering.RelationStatus? = nil,
            relationType: TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering.RelationType? = nil
        ) {
            self.advertiserShowStatus = advertiserShowStatus
            self.keyword = keyword
            self.relationStatus = relationStatus
            self.relationType = relationType
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Get {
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
