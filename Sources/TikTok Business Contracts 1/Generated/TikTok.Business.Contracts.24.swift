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

extension TikTokBusinessContracts1.Bc.Partner {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Asset: Asset.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: TikTokBusinessContracts1.Bc.Partner.Asset.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Delete
            func get(_ query: TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/partner/asset/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Partner.Asset.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/partner/asset/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var assetIds: [String]
        public var assetType: TikTokBusinessContracts1.Bc.Partner.Asset.Request.Delete.AssetType
        public var bcId: String
        public var partnerId: String

        public init(assetIds: [String], assetType: TikTokBusinessContracts1.Bc.Partner.Asset.Request.Delete.AssetType, bcId: String, partnerId: String) {
            self.assetIds = assetIds
            self.assetType = assetType
            self.bcId = bcId
            self.partnerId = partnerId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var partnerId: String
        public var assetType: TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.AssetType
        public var shareType: TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.ShareType
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            bcId: String,
            partnerId: String,
            assetType: TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.AssetType,
            shareType: TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.ShareType,
            filtering: JSON.Text<TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.bcId = bcId
            self.partnerId = partnerId
            self.assetType = assetType
            self.shareType = shareType
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Reply {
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

extension TikTokBusinessContracts1.Bc.Partner.Asset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Request.Delete.AssetType {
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

extension TikTokBusinessContracts1.Bc.Partner.Asset.Request.Delete {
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

extension TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.AssetType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.ShareType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery {
    public enum AssetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case advertiser = "ADVERTISER"
        case catalog = "CATALOG"
        case domain = "DOMAIN"
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery {
    public enum ShareType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case shared = "SHARED"
        case sharing = "SHARING"
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var keyword: String?

        public init(keyword: String? = nil) {
            self.keyword = keyword
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Get {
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
