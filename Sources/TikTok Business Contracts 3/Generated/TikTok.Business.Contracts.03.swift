public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts3.Report {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Task: Task.Interface, Sendable {
        public protocol Interface {
            func cancel(_ request: TikTokBusinessContracts3.Report.Task.Request.Cancel) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Report.Task.Reply.Cancel
            func check(_ query: TikTokBusinessContracts3.Report.Task.Request.CheckQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Report.Task.Reply.Check
            func create(_ request: TikTokBusinessContracts3.Report.Task.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Report.Task.Reply.Create
        }
    }
}

extension TikTokBusinessContracts3.Report.Task: HTTP.Interface {}

extension TikTokBusinessContracts3.Report.Task.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/report/task/cancel"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.Report.Task.Request.Cancel.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Report.Task.Reply.Cancel.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Report.Task.Reply.Cancel.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Report.Task.Check: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/report/task/check"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.Report.Task.Request.CheckQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Report.Task.Reply.Check.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Report.Task.Reply.Check.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Report.Task.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/report/task/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.Report.Task.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Report.Task.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Report.Task.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Report.Task {
    public enum Request {}
}

extension TikTokBusinessContracts3.Report.Task.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var taskId: String

        public init(advertiserId: String, taskId: String) {
            self.advertiserId = advertiserId
            self.taskId = taskId
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CheckQuery: Hashable, Sendable, Form.Coded {
        public var taskId: String
        public var advertiserId: String

        public init(taskId: String, advertiserId: String) {
            self.taskId = taskId
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dimensions: [String]
        public var reportType: TikTokBusinessContracts3.Report.Task.Request.Create.ReportType
        public var advertiserId: String?
        public var advertiserIds: [String]?
        public var dataLevel: TikTokBusinessContracts3.Report.Task.Request.Create.DataLevel?
        public var enableReportTitleTranslation: Bool?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var fileName: String?
        public var filtering: [TikTokBusinessContracts3.Report.Task.Request.Create.Filtering]?
        public var metrics: [String]?
        public var orderField: String?
        public var orderType: TikTokBusinessContracts3.Report.Task.Request.Create.OrderType?
        public var outputFormat: TikTokBusinessContracts3.Report.Task.Request.Create.OutputFormat?
        public var queryLifetime: Bool?
        public var serviceType: TikTokBusinessContracts3.Report.Task.Request.Create.ServiceType?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            dimensions: [String],
            reportType: TikTokBusinessContracts3.Report.Task.Request.Create.ReportType,
            advertiserId: String? = nil,
            advertiserIds: [String]? = nil,
            dataLevel: TikTokBusinessContracts3.Report.Task.Request.Create.DataLevel? = nil,
            enableReportTitleTranslation: Bool? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            fileName: String? = nil,
            filtering: [TikTokBusinessContracts3.Report.Task.Request.Create.Filtering]? = nil,
            metrics: [String]? = nil,
            orderField: String? = nil,
            orderType: TikTokBusinessContracts3.Report.Task.Request.Create.OrderType? = nil,
            outputFormat: TikTokBusinessContracts3.Report.Task.Request.Create.OutputFormat? = nil,
            queryLifetime: Bool? = nil,
            serviceType: TikTokBusinessContracts3.Report.Task.Request.Create.ServiceType? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.dimensions = dimensions
            self.reportType = reportType
            self.advertiserId = advertiserId
            self.advertiserIds = advertiserIds
            self.dataLevel = dataLevel
            self.enableReportTitleTranslation = enableReportTitleTranslation
            self.endDate = endDate
            self.fileName = fileName
            self.filtering = filtering
            self.metrics = metrics
            self.orderField = orderField
            self.orderType = orderType
            self.outputFormat = outputFormat
            self.queryLifetime = queryLifetime
            self.serviceType = serviceType
            self.startDate = startDate
        }
    }
}

extension TikTokBusinessContracts3.Report.Task {
    public enum Reply {}
}

extension TikTokBusinessContracts3.Report.Task.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Report.Task.Reply.Cancel.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Report.Task.Reply.Cancel.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Check: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Report.Task.Reply.Check.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Report.Task.Reply.Check.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Report.Task.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Report.Task.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Reply.Cancel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var message: JSON?
        public var status: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(message: JSON? = nil, status: JSON? = nil, additional: [String: JSON] = [:]) {
            self.message = message
            self.status = status
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Reply.Check {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var message: JSON?
        public var status: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(message: JSON? = nil, status: JSON? = nil, additional: [String: JSON] = [:]) {
            self.message = message
            self.status = status
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create.DataLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUCTION_AD": .auctionAd
            case "AUCTION_ADGROUP": .auctionAdgroup
            case "AUCTION_ADVERTISER": .auctionAdvertiser
            case "AUCTION_CAMPAIGN": .auctionCampaign
            case "RESERVATION_AD": .reservationAd
            case "RESERVATION_ADGROUP": .reservationAdgroup
            case "RESERVATION_ADVERTISER": .reservationAdvertiser
            case "RESERVATION_CAMPAIGN": .reservationCampaign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auctionAd: "AUCTION_AD"
        case .auctionAdgroup: "AUCTION_ADGROUP"
        case .auctionAdvertiser: "AUCTION_ADVERTISER"
        case .auctionCampaign: "AUCTION_CAMPAIGN"
        case .reservationAd: "RESERVATION_AD"
        case .reservationAdgroup: "RESERVATION_ADGROUP"
        case .reservationAdvertiser: "RESERVATION_ADVERTISER"
        case .reservationCampaign: "RESERVATION_CAMPAIGN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create.Filtering.FilterType {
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

extension TikTokBusinessContracts3.Report.Task.Request.Create.Filtering {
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

extension TikTokBusinessContracts3.Report.Task.Request.Create.OrderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASC": .asc
            case "DESC": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "ASC"
        case .desc: "DESC"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CSV_DOWNLOAD": .csvDownload
            case "CSV_STRING": .csvString
            case "XLSX_DOWNLOAD": .xlsxDownload
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .csvDownload: "CSV_DOWNLOAD"
        case .csvString: "CSV_STRING"
        case .xlsxDownload: "XLSX_DOWNLOAD"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create.ReportType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUDIENCE": .audience
            case "BASIC": .basic
            case "CATALOG": .catalog
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audience: "AUDIENCE"
        case .basic: "BASIC"
        case .catalog: "CATALOG"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUCTION": .auction
            case "RESERVATION": .reservation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auction: "AUCTION"
        case .reservation: "RESERVATION"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create {
    public enum DataLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auctionAd
        case auctionAdgroup
        case auctionAdvertiser
        case auctionCampaign
        case reservationAd
        case reservationAdgroup
        case reservationAdvertiser
        case reservationCampaign
        case other(String)
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var fieldName: String?
        public var filterType: TikTokBusinessContracts3.Report.Task.Request.Create.Filtering.FilterType?
        public var filterValue: String?

        public init(fieldName: String? = nil, filterType: TikTokBusinessContracts3.Report.Task.Request.Create.Filtering.FilterType? = nil, filterValue: String? = nil) {
            self.fieldName = fieldName
            self.filterType = filterType
            self.filterValue = filterValue
        }
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create {
    public enum OrderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csvDownload
        case csvString
        case xlsxDownload
        case other(String)
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create {
    public enum ReportType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audience
        case basic
        case catalog
        case other(String)
    }
}

extension TikTokBusinessContracts3.Report.Task.Request.Create {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auction
        case reservation
        case other(String)
    }
}

extension TikTokBusinessContracts3.Report.Task.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var taskId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(taskId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.taskId = taskId
            self.additional = additional
        }
    }
}
