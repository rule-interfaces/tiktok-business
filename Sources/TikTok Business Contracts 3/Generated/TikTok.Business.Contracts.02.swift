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

extension TikTokBusinessContracts3.Report {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrated: Integrated.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Report.Integrated.Reply.Get
        }
    }
}

extension TikTokBusinessContracts3.Report.Integrated: HTTP.Interface {}

extension TikTokBusinessContracts3.Report.Integrated.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/report/integrated/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Report.Integrated.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Report.Integrated.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Report.Integrated {
    public enum Request {}
}

extension TikTokBusinessContracts3.Report.Integrated.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var reportType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.ReportType
        public var page: Int64?
        public var pageSize: Int64?
        public var enableTotalMetrics: Bool?
        public var multiAdvReportInUtcTime: Bool?
        public var queryMode: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.QueryMode?
        public var advertiserId: String?
        public var advertiserIds: JSON.Text<[String]>?
        public var bcId: String?
        public var serviceType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.ServiceType?
        public var dataLevel: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.DataLevel?
        public var dimensions: JSON.Text<[String]>?
        public var metrics: JSON.Text<[String]>?
        public var startDate: String?
        public var endDate: String?
        public var queryLifetime: Bool?
        public var orderField: String?
        public var orderType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.OrderType?
        public var filtering: JSON.Text<[TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.Filtering]>?

        public init(
            reportType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.ReportType,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            enableTotalMetrics: Bool? = nil,
            multiAdvReportInUtcTime: Bool? = nil,
            queryMode: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.QueryMode? = nil,
            advertiserId: String? = nil,
            advertiserIds: JSON.Text<[String]>? = nil,
            bcId: String? = nil,
            serviceType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.ServiceType? = nil,
            dataLevel: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.DataLevel? = nil,
            dimensions: JSON.Text<[String]>? = nil,
            metrics: JSON.Text<[String]>? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            queryLifetime: Bool? = nil,
            orderField: String? = nil,
            orderType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.OrderType? = nil,
            filtering: JSON.Text<[TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.Filtering]>? = nil
        ) {
            self.reportType = reportType
            self.page = page
            self.pageSize = pageSize
            self.enableTotalMetrics = enableTotalMetrics
            self.multiAdvReportInUtcTime = multiAdvReportInUtcTime
            self.queryMode = queryMode
            self.advertiserId = advertiserId
            self.advertiserIds = advertiserIds
            self.bcId = bcId
            self.serviceType = serviceType
            self.dataLevel = dataLevel
            self.dimensions = dimensions
            self.metrics = metrics
            self.startDate = startDate
            self.endDate = endDate
            self.queryLifetime = queryLifetime
            self.orderField = orderField
            self.orderType = orderType
            self.filtering = filtering
        }
    }
}

extension TikTokBusinessContracts3.Report.Integrated {
    public enum Reply {}
}

extension TikTokBusinessContracts3.Report.Integrated.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Report.Integrated.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Report.Integrated.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.QueryMode {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.ServiceType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.ReportType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.DataLevel {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.OrderType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.Filtering.FilterType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BETWEEN": .between
            case "GREATER_EQUAL": .greaterEqual
            case "GREATER_THAN": .greaterThan
            case "IN": .`in`
            case "LOWER_EQUAL": .lowerEqual
            case "LOWER_THAN": .lowerThan
            case "MATCH": .match
            case "RANGE": .range
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .between: "BETWEEN"
        case .greaterEqual: "GREATER_EQUAL"
        case .greaterThan: "GREATER_THAN"
        case .`in`: "IN"
        case .lowerEqual: "LOWER_EQUAL"
        case .lowerThan: "LOWER_THAN"
        case .match: "MATCH"
        case .range: "RANGE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.Filtering {
    public enum FilterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case between
        case greaterEqual
        case greaterThan
        case `in`
        case lowerEqual
        case lowerThan
        case match
        case range
        case other(String)
    }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery {
    public enum QueryMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case regular = "REGULAR"
        case chunk = "CHUNK"
    }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery {
    public enum ServiceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auction = "AUCTION"
        case reservation = "RESERVATION"
    }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery {
    public enum ReportType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case audience = "AUDIENCE"
        case basic = "BASIC"
        case bc = "BC"
        case catalog = "CATALOG"
        case playableMaterial = "PLAYABLE_MATERIAL"
        case ttShop = "TT_SHOP"
    }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery {
    public enum DataLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auctionAd = "AUCTION_AD"
        case auctionAdgroup = "AUCTION_ADGROUP"
        case auctionAdvertiser = "AUCTION_ADVERTISER"
        case auctionCampaign = "AUCTION_CAMPAIGN"
        case reservationAd = "RESERVATION_AD"
        case reservationAdgroup = "RESERVATION_ADGROUP"
        case reservationAdvertiser = "RESERVATION_ADVERTISER"
        case reservationCampaign = "RESERVATION_CAMPAIGN"
    }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery {
    public enum OrderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TikTokBusinessContracts3.Report.Integrated.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var fieldName: String
        public var filterType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.Filtering.FilterType
        public var filterValue: String

        public init(fieldName: String, filterType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.Filtering.FilterType, filterValue: String) {
            self.fieldName = fieldName
            self.filterType = filterType
            self.filterValue = filterValue
        }
    }
}

extension TikTokBusinessContracts3.Report.Integrated.Reply.Get {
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
