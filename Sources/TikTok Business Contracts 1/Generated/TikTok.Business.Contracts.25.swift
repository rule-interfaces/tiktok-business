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
    public struct Partner: Partner.Interface, Sendable {
        public protocol Interface {
            var asset: TikTokBusinessContracts1.Bc.Partner.Asset { get }
            func add(_ request: TikTokBusinessContracts1.Bc.Partner.Request.Add) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Partner.Reply.Add
            func delete(_ request: TikTokBusinessContracts1.Bc.Partner.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Partner.Reply.Delete
            func get(_ query: TikTokBusinessContracts1.Bc.Partner.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Partner.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Partner.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/partner/add"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Partner.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Partner.Reply.Add.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Partner.Reply.Add.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/partner/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Partner.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Partner.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Partner.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/partner/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Partner.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Partner.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Partner.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Partner {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Partner.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public let assetType: TikTokBusinessContracts1.Bc.Partner.Request.Add.AssetType
        public var bcId: String
        public var advertiserRole: TikTokBusinessContracts1.Bc.Partner.Request.Add.AdvertiserRole?
        public var assetIds: [String]?
        public var catalogRole: TikTokBusinessContracts1.Bc.Partner.Request.Add.CatalogRole?
        public var partnerId: String?
        public var sourceChildBcId: String?
        public var targetChildBcId: String?

        public init(
            bcId: String,
            advertiserRole: TikTokBusinessContracts1.Bc.Partner.Request.Add.AdvertiserRole? = nil,
            assetIds: [String]? = nil,
            catalogRole: TikTokBusinessContracts1.Bc.Partner.Request.Add.CatalogRole? = nil,
            partnerId: String? = nil,
            sourceChildBcId: String? = nil,
            targetChildBcId: String? = nil
        ) {
            self.bcId = bcId
            self.advertiserRole = advertiserRole
            self.assetIds = assetIds
            self.catalogRole = catalogRole
            self.partnerId = partnerId
            self.sourceChildBcId = sourceChildBcId
            self.targetChildBcId = targetChildBcId
            self.assetType = .advertiser
        }

        private init(
            assetType: TikTokBusinessContracts1.Bc.Partner.Request.Add.AssetType,
            bcId: String,
            advertiserRole: TikTokBusinessContracts1.Bc.Partner.Request.Add.AdvertiserRole?,
            assetIds: [String]?,
            catalogRole: TikTokBusinessContracts1.Bc.Partner.Request.Add.CatalogRole?,
            partnerId: String?,
            sourceChildBcId: String?,
            targetChildBcId: String?
        ) {
            self.assetType = assetType
            self.bcId = bcId
            self.advertiserRole = advertiserRole
            self.assetIds = assetIds
            self.catalogRole = catalogRole
            self.partnerId = partnerId
            self.sourceChildBcId = sourceChildBcId
            self.targetChildBcId = targetChildBcId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var partnerId: String

        public init(bcId: String, partnerId: String) {
            self.bcId = bcId
            self.partnerId = partnerId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var page: Int64?
        public var pageSize: Int64?
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.Partner.Request.GetQuery.Filtering>?

        public init(bcId: String, page: Int64? = nil, pageSize: Int64? = nil, filtering: JSON.Text<TikTokBusinessContracts1.Bc.Partner.Request.GetQuery.Filtering>? = nil) {
            self.bcId = bcId
            self.page = page
            self.pageSize = pageSize
            self.filtering = filtering
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Partner.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Bc.Partner.Reply {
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

extension TikTokBusinessContracts1.Bc.Partner.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Partner.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Partner.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Request.Add.AdvertiserRole {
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

extension TikTokBusinessContracts1.Bc.Partner.Request.Add.AssetType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.Partner.Request.Add.CatalogRole {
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

extension TikTokBusinessContracts1.Bc.Partner.Request.Add {
    public enum AdvertiserRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case analyst
        case `operator`
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Request.Add {
    public enum AssetType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advertiser = "ADVERTISER"
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Request.Add {
    public enum CatalogRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case adPromote
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension TikTokBusinessContracts1.Bc.Partner.Reply.Get {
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
