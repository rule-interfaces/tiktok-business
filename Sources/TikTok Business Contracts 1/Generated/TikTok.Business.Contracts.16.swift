public import Coder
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
    public struct Asset: Asset.Interface, Sendable {
        public protocol Interface {
            var admin: TikTokBusinessContracts1.Bc.Asset.Admin { get }
            var member: TikTokBusinessContracts1.Bc.Asset.Member { get }
            var partner: TikTokBusinessContracts1.Bc.Asset.Partner { get }
            func assign(_ request: TikTokBusinessContracts1.Bc.Asset.Request.Assign) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Reply.Assign
            func get(_ query: TikTokBusinessContracts1.Bc.Asset.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Reply.Get
            func unassign(_ request: TikTokBusinessContracts1.Bc.Asset.Request.Unassign) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Reply.Unassign
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Asset.Assign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/asset/assign"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Asset.Request.Assign.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Asset.Reply.Assign.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Asset.Reply.Assign.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/asset/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Asset.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Asset.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Asset.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Unassign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/asset/unassign"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Asset.Request.Unassign.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Asset.Reply.Unassign.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Asset.Reply.Unassign.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Asset {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Asset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assign: Hashable, Sendable, JSON.Coded {
        public var assetId: String
        public var assetType: TikTokBusinessContracts1.Bc.Asset.Request.Assign.AssetType
        public var bcId: String
        public var userId: String
        public var advertiserRole: TikTokBusinessContracts1.Bc.Asset.Request.Assign.AdvertiserRole?
        public var catalogRole: TikTokBusinessContracts1.Bc.Asset.Request.Assign.CatalogRole?
        public var formLibraryRole: String?
        public var storeRole: TikTokBusinessContracts1.Bc.Asset.Request.Assign.StoreRole?
        public var ttAccountRoles: [TikTokBusinessContracts1.Bc.Asset.Request.Assign.TtAccountRoles]?

        public init(
            assetId: String,
            assetType: TikTokBusinessContracts1.Bc.Asset.Request.Assign.AssetType,
            bcId: String,
            userId: String,
            advertiserRole: TikTokBusinessContracts1.Bc.Asset.Request.Assign.AdvertiserRole? = nil,
            catalogRole: TikTokBusinessContracts1.Bc.Asset.Request.Assign.CatalogRole? = nil,
            formLibraryRole: String? = nil,
            storeRole: TikTokBusinessContracts1.Bc.Asset.Request.Assign.StoreRole? = nil,
            ttAccountRoles: [TikTokBusinessContracts1.Bc.Asset.Request.Assign.TtAccountRoles]? = nil
        ) {
            self.assetId = assetId
            self.assetType = assetType
            self.bcId = bcId
            self.userId = userId
            self.advertiserRole = advertiserRole
            self.catalogRole = catalogRole
            self.formLibraryRole = formLibraryRole
            self.storeRole = storeRole
            self.ttAccountRoles = ttAccountRoles
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var assetType: TikTokBusinessContracts1.Bc.Asset.Request.GetQuery.AssetType
        public var childBcId: String?
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.Asset.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            bcId: String,
            assetType: TikTokBusinessContracts1.Bc.Asset.Request.GetQuery.AssetType,
            childBcId: String? = nil,
            filtering: JSON.Text<TikTokBusinessContracts1.Bc.Asset.Request.GetQuery.Filtering>? = nil,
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

extension TikTokBusinessContracts1.Bc.Asset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unassign: Hashable, Sendable, JSON.Coded {
        public var assetId: String
        public var assetType: TikTokBusinessContracts1.Bc.Asset.Request.Unassign.AssetType
        public var bcId: String
        public var userId: String

        public init(assetId: String, assetType: TikTokBusinessContracts1.Bc.Asset.Request.Unassign.AssetType, bcId: String, userId: String) {
            self.assetId = assetId
            self.assetType = assetType
            self.bcId = bcId
            self.userId = userId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Asset.Reply {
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

extension TikTokBusinessContracts1.Bc.Asset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Asset.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Asset.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unassign: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Bc.Asset.Request.Assign.AdvertiserRole {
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

extension TikTokBusinessContracts1.Bc.Asset.Request.Assign.AssetType {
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

extension TikTokBusinessContracts1.Bc.Asset.Request.Assign.CatalogRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "AD_PROMOTE": .adPromote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .adPromote: "AD_PROMOTE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Request.Assign.StoreRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD_PROMOTION": .adPromotion
            case "MANAGER": .manager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adPromotion: "AD_PROMOTION"
        case .manager: "MANAGER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Request.Assign.TtAccountRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIRECT_MESSAGE": .directMessage
            case "LIVE": .live
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .directMessage: "DIRECT_MESSAGE"
        case .live: "LIVE"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Request.Assign {
    public enum AdvertiserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case analyst
        case `operator`
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Request.Assign {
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

extension TikTokBusinessContracts1.Bc.Asset.Request.Assign {
    public enum CatalogRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case adPromote
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Request.Assign {
    public enum StoreRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adPromotion
        case manager
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Request.Assign {
    public enum TtAccountRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case directMessage
        case live
        case post
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Request.GetQuery.AssetType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.Asset.Request.GetQuery {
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

extension TikTokBusinessContracts1.Bc.Asset.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var keyword: String?
        public var userEmail: Coder::Coder.Text<Email::Email.Address>?
        public var userId: String?

        public init(keyword: String? = nil, userEmail: Coder::Coder.Text<Email::Email.Address>? = nil, userId: String? = nil) {
            self.keyword = keyword
            self.userEmail = userEmail
            self.userId = userId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Reply.Get {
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

extension TikTokBusinessContracts1.Bc.Asset.Request.Unassign.AssetType {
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

extension TikTokBusinessContracts1.Bc.Asset.Request.Unassign {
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
