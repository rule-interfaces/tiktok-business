public import Form
import Form_Decimal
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
public import JSON_Decimal
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bc: Bc.Interface, Sendable {
        public protocol Interface {
            var advertiser: TikTokBusinessContracts1.Bc.Advertiser { get }
            var account: TikTokBusinessContracts1.Bc.Account { get }
            var asset: TikTokBusinessContracts1.Bc.Asset { get }
            var assetGroup: TikTokBusinessContracts1.Bc.AssetGroup { get }
            var balance: TikTokBusinessContracts1.Bc.Balance { get }
            var billingGroup: TikTokBusinessContracts1.Bc.BillingGroup { get }
            var image: TikTokBusinessContracts1.Bc.Image { get }
            var invoice: TikTokBusinessContracts1.Bc.Invoice { get }
            var member: TikTokBusinessContracts1.Bc.Member { get }
            var partner: TikTokBusinessContracts1.Bc.Partner { get }
            var pixel: TikTokBusinessContracts1.Bc.Pixel { get }
            var transaction: TikTokBusinessContracts1.Bc.Transaction { get }
            func create(_ request: TikTokBusinessContracts1.Bc.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Reply.Create
            func get(_ query: TikTokBusinessContracts1.Bc.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Reply.Get
            func transfer(_ request: TikTokBusinessContracts1.Bc.Request.Transfer) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Reply.Transfer
        }
    }
}

extension TikTokBusinessContracts1.Bc: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Transfer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/transfer"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Request.Transfer.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Reply.Transfer.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Reply.Transfer.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bcName: String
        public var timezone: String
        public var companyName: String?
        public var contactInfo: TikTokBusinessContracts1.Bc.Request.Create.ContactInfo?
        public var currency: String?
        public var pluginPartner: String?
        public var registeredArea: String?
        public var type: TikTokBusinessContracts1.Bc.Request.Create.TypeValue?

        public init(
            bcName: String,
            timezone: String,
            companyName: String? = nil,
            contactInfo: TikTokBusinessContracts1.Bc.Request.Create.ContactInfo? = nil,
            currency: String? = nil,
            pluginPartner: String? = nil,
            registeredArea: String? = nil,
            type: TikTokBusinessContracts1.Bc.Request.Create.TypeValue? = nil
        ) {
            self.bcName = bcName
            self.timezone = timezone
            self.companyName = companyName
            self.contactInfo = contactInfo
            self.currency = currency
            self.pluginPartner = pluginPartner
            self.registeredArea = registeredArea
            self.type = type
        }
    }
}

extension TikTokBusinessContracts1.Bc.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String?
        public var scene: TikTokBusinessContracts1.Bc.Request.GetQuery.Scene?
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            bcId: String? = nil,
            scene: TikTokBusinessContracts1.Bc.Request.GetQuery.Scene? = nil,
            filtering: JSON.Text<TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.bcId = bcId
            self.scene = scene
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var transferType: TikTokBusinessContracts1.Bc.Request.Transfer.TransferType
        public var advertiserId: String?
        public var cashAmount: JSON.Decimal?
        public var childBcId: String?
        public var grantAmount: JSON.Decimal?
        public var requestId: String?
        public var transferLevel: String?

        public init(
            bcId: String,
            transferType: TikTokBusinessContracts1.Bc.Request.Transfer.TransferType,
            advertiserId: String? = nil,
            cashAmount: JSON.Decimal? = nil,
            childBcId: String? = nil,
            grantAmount: JSON.Decimal? = nil,
            requestId: String? = nil,
            transferLevel: String? = nil
        ) {
            self.bcId = bcId
            self.transferType = transferType
            self.advertiserId = advertiserId
            self.cashAmount = cashAmount
            self.childBcId = childBcId
            self.grantAmount = grantAmount
            self.requestId = requestId
            self.transferLevel = transferLevel
        }
    }
}

extension TikTokBusinessContracts1.Bc {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Reply.Transfer.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Reply.Transfer.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NORMAL": .normal
            case "SELF_SERVICE": .selfService
            case "SELF_SERVICE_AGENCY": .selfServiceAgency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "NORMAL"
        case .selfService: "SELF_SERVICE"
        case .selfServiceAgency: "SELF_SERVICE_AGENCY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactInfo: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?
        public var phone: String?
        public var phoneRegionCode: String?
        public var secondaryIndustry: String?

        public init(email: String? = nil, name: String? = nil, phone: String? = nil, phoneRegionCode: String? = nil, secondaryIndustry: String? = nil) {
            self.email = email
            self.name = name
            self.phone = phone
            self.phoneRegionCode = phoneRegionCode
            self.secondaryIndustry = secondaryIndustry
        }
    }
}

extension TikTokBusinessContracts1.Bc.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case selfService
        case selfServiceAgency
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var bcId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(bcId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.bcId = bcId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Bc.Request.GetQuery.Scene {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering.KeywordType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASSET": .asset
            case "MEMBER": .member
            case "PARTNER": .partner
            case "TIER": .tier
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asset: "ASSET"
        case .member: "MEMBER"
        case .partner: "PARTNER"
        case .tier: "TIER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering.RelationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHILD": .child
            case "PARENT": .parent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .child: "CHILD"
        case .parent: "PARENT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering {
    public enum KeywordType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asset
        case member
        case partner
        case tier
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering {
    public enum RelationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case child
        case parent
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Request.GetQuery {
    public enum Scene: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case singleAccount = "SINGLE_ACCOUNT"
        case tieredAccount = "TIERED_ACCOUNT"
    }
}

extension TikTokBusinessContracts1.Bc.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var keyword: String?
        public var keywordType: TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering.KeywordType?
        public var relationType: TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering.RelationType?

        public init(
            keyword: String? = nil,
            keywordType: TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering.KeywordType? = nil,
            relationType: TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering.RelationType? = nil
        ) {
            self.keyword = keyword
            self.keywordType = keywordType
            self.relationType = relationType
        }
    }
}

extension TikTokBusinessContracts1.Bc.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        public var pageInfo: JSON?
        public var parentBc: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, pageInfo: JSON? = nil, parentBc: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.pageInfo = pageInfo
            self.parentBc = parentBc
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Bc.Request.Transfer.TransferType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECHARGE": .recharge
            case "REFUND": .refund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recharge: "RECHARGE"
        case .refund: "REFUND"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Request.Transfer {
    public enum TransferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recharge
        case refund
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Reply.Transfer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advertiserId: JSON?
        public var bcId: JSON?
        public var childBcId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(advertiserId: JSON? = nil, bcId: JSON? = nil, childBcId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.advertiserId = advertiserId
            self.bcId = bcId
            self.childBcId = childBcId
            self.additional = additional
        }
    }
}
