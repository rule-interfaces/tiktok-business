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

extension TikTokBusinessContracts2.GmvMax {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Report: Report.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Report.Reply.Get
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Report: HTTP.Interface {}

extension TikTokBusinessContracts2.GmvMax.Report.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/gmv_max/report/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.self).minimum(1, "store_ids") { $0.storeIds.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.GmvMax.Report.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.GmvMax.Report.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.GmvMax.Report {
    public enum Request {}
}

extension TikTokBusinessContracts2.GmvMax.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var storeIds: JSON.Text<[String]>
        public var dimensions: JSON.Text<[String]>
        public var metrics: JSON.Text<[String]>
        public var startDate: String
        public var endDate: String
        public var enableTotalMetrics: Bool?
        public var filtering: JSON.Text<TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering>?
        public var sortField: String?
        public var sortType: TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.SortType?
        public var page: Int64?
        public var pageSize: Int64?
        public var contextInfo: JSON.Text<TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.ContextInfo>?

        public init(
            advertiserId: String,
            storeIds: JSON.Text<[String]>,
            dimensions: JSON.Text<[String]>,
            metrics: JSON.Text<[String]>,
            startDate: String,
            endDate: String,
            enableTotalMetrics: Bool? = nil,
            filtering: JSON.Text<TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering>? = nil,
            sortField: String? = nil,
            sortType: TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.SortType? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            contextInfo: JSON.Text<TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.ContextInfo>? = nil
        ) {
            self.advertiserId = advertiserId
            self.storeIds = storeIds
            self.dimensions = dimensions
            self.metrics = metrics
            self.startDate = startDate
            self.endDate = endDate
            self.enableTotalMetrics = enableTotalMetrics
            self.filtering = filtering
            self.sortField = sortField
            self.sortType = sortType
            self.page = page
            self.pageSize = pageSize
            self.contextInfo = contextInfo
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Report {
    public enum Reply {}
}

extension TikTokBusinessContracts2.GmvMax.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.GmvMax.Report.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.GmvMax.Report.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.CampaignStatuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATUS_DELETE": .statusDelete
            case "STATUS_DELIVERY_OK": .statusDeliveryOk
            case "STATUS_DISABLE": .statusDisable
            case "STATUS_NOT_DELIVERY": .statusNotDelivery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .statusDelete: "STATUS_DELETE"
        case .statusDeliveryOk: "STATUS_DELIVERY_OK"
        case .statusDisable: "STATUS_DISABLE"
        case .statusNotDelivery: "STATUS_NOT_DELIVERY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.CreativeDeliveryStatuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_QUEUE": .inQueue
            case "LEARNING": .learning
            case "DELIVERING": .delivering
            case "NOT_DELIVERYING": .notDeliverying
            case "AUTHORIZATION_NEEDED": .authorizationNeeded
            case "EXCLUDED": .excluded
            case "UNAVAILABLE": .unavailable
            case "REJECTED": .rejected
            case "NOT_ACTIVE": .notActive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inQueue: "IN_QUEUE"
        case .learning: "LEARNING"
        case .delivering: "DELIVERING"
        case .notDeliverying: "NOT_DELIVERYING"
        case .authorizationNeeded: "AUTHORIZATION_NEEDED"
        case .excluded: "EXCLUDED"
        case .unavailable: "UNAVAILABLE"
        case .rejected: "REJECTED"
        case .notActive: "NOT_ACTIVE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.CreativeTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADS_AND_ORGANIC": .adsAndOrganic
            case "ORGANIC": .organic
            case "REMOVED": .removed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adsAndOrganic: "ADS_AND_ORGANIC"
        case .organic: "ORGANIC"
        case .removed: "REMOVED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.GmvMaxPromotionTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRODUCT": .product
            case "LIVE": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .product: "PRODUCT"
        case .live: "LIVE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering {
    public enum CampaignStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case statusDelete
        case statusDeliveryOk
        case statusDisable
        case statusNotDelivery
        case other(String)
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering {
    public enum CreativeDeliveryStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inQueue
        case learning
        case delivering
        case notDeliverying
        case authorizationNeeded
        case excluded
        case unavailable
        case rejected
        case notActive
        case other(String)
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering {
    public enum CreativeTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adsAndOrganic
        case organic
        case removed
        case other(String)
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering {
    public enum GmvMaxPromotionTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case product
        case live
        case other(String)
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.SortType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var campaignIds: [String]?
        public var campaignName: String?
        public var campaignStatuses: [TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.CampaignStatuses]?
        public var creativeDeliveryStatuses: [TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.CreativeDeliveryStatuses]?
        public var creativeTypes: [TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.CreativeTypes]?
        public var gmvMaxPromotionTypes: [TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.GmvMaxPromotionTypes]?
        public var itemGroupIds: [String]?
        public var itemIds: [String]?
        public var roomIds: [String]?
        public var searchWord: String?

        public init(
            campaignIds: [String]? = nil,
            campaignName: String? = nil,
            campaignStatuses: [TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.CampaignStatuses]? = nil,
            creativeDeliveryStatuses: [TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.CreativeDeliveryStatuses]? = nil,
            creativeTypes: [TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.CreativeTypes]? = nil,
            gmvMaxPromotionTypes: [TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering.GmvMaxPromotionTypes]? = nil,
            itemGroupIds: [String]? = nil,
            itemIds: [String]? = nil,
            roomIds: [String]? = nil,
            searchWord: String? = nil
        ) {
            self.campaignIds = campaignIds
            self.campaignName = campaignName
            self.campaignStatuses = campaignStatuses
            self.creativeDeliveryStatuses = creativeDeliveryStatuses
            self.creativeTypes = creativeTypes
            self.gmvMaxPromotionTypes = gmvMaxPromotionTypes
            self.itemGroupIds = itemGroupIds
            self.itemIds = itemIds
            self.roomIds = roomIds
            self.searchWord = searchWord
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery {
    public enum SortType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextInfo: Hashable, Sendable, JSON.Coded {
        public var appId: Int64?
        public var coreUserId: Int64?
        public var developerId: Int64?
        public var referer: String?
        public var userAgent: String?
        public var xForwardedFor: String?
        public var xRealIp: String?

        public init(appId: Int64? = nil, coreUserId: Int64? = nil, developerId: Int64? = nil, referer: String? = nil, userAgent: String? = nil, xForwardedFor: String? = nil, xRealIp: String? = nil) {
            self.appId = appId
            self.coreUserId = coreUserId
            self.developerId = developerId
            self.referer = referer
            self.userAgent = userAgent
            self.xForwardedFor = xForwardedFor
            self.xRealIp = xRealIp
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Report.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        public var pageInfo: JSON?
        public var totalMetrics: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, pageInfo: JSON? = nil, totalMetrics: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.pageInfo = pageInfo
            self.totalMetrics = totalMetrics
            self.additional = additional
        }
    }
}
