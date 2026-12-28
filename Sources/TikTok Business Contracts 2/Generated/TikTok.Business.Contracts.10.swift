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

extension TikTokBusinessContracts2.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feed: Feed.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TikTokBusinessContracts2.Catalog.Feed.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Feed.Reply.Create
            func delete(_ request: TikTokBusinessContracts2.Catalog.Feed.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Feed.Reply.Delete
            func get(_ query: TikTokBusinessContracts2.Catalog.Feed.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Feed.Reply.Get
            func log(_ query: TikTokBusinessContracts2.Catalog.Feed.Request.LogQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Feed.Reply.Log
            func update(_ request: TikTokBusinessContracts2.Catalog.Feed.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Feed.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed: HTTP.Interface {}

extension TikTokBusinessContracts2.Catalog.Feed.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/feed/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Feed.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Feed.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Feed.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/feed/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Feed.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Feed.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Feed.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/catalog/feed/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Catalog.Feed.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Feed.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Feed.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Log: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/catalog/feed/log"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Catalog.Feed.Request.LogQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Feed.Reply.Log.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Feed.Reply.Log.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/feed/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Feed.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Feed.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Feed.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Feed {
    public enum Request {}
}

extension TikTokBusinessContracts2.Catalog.Feed.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String
        public var feedName: String
        public var updateMode: TikTokBusinessContracts2.Catalog.Feed.Request.Create.UpdateMode
        public var scheduleParam: TikTokBusinessContracts2.Catalog.Feed.Request.Create.ScheduleParam?

        public init(
            bcId: String,
            catalogId: String,
            feedName: String,
            updateMode: TikTokBusinessContracts2.Catalog.Feed.Request.Create.UpdateMode,
            scheduleParam: TikTokBusinessContracts2.Catalog.Feed.Request.Create.ScheduleParam? = nil
        ) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.feedName = feedName
            self.updateMode = updateMode
            self.scheduleParam = scheduleParam
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String
        public var feedId: String

        public init(bcId: String, catalogId: String, feedId: String) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.feedId = feedId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var catalogId: String
        public var feedId: String?

        public init(bcId: String, catalogId: String, feedId: String? = nil) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.feedId = feedId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct LogQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var catalogId: String
        public var feedId: String
        public var contextInfo: JSON.Text<TikTokBusinessContracts2.Catalog.Feed.Request.LogQuery.ContextInfo>?

        public init(bcId: String, catalogId: String, feedId: String, contextInfo: JSON.Text<TikTokBusinessContracts2.Catalog.Feed.Request.LogQuery.ContextInfo>? = nil) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.feedId = feedId
            self.contextInfo = contextInfo
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String
        public var feedId: String
        public var feedName: String
        public var updateMode: TikTokBusinessContracts2.Catalog.Feed.Request.Update.UpdateMode
        public var scheduleParam: TikTokBusinessContracts2.Catalog.Feed.Request.Update.ScheduleParam?

        public init(
            bcId: String,
            catalogId: String,
            feedId: String,
            feedName: String,
            updateMode: TikTokBusinessContracts2.Catalog.Feed.Request.Update.UpdateMode,
            scheduleParam: TikTokBusinessContracts2.Catalog.Feed.Request.Update.ScheduleParam? = nil
        ) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.feedId = feedId
            self.feedName = feedName
            self.updateMode = updateMode
            self.scheduleParam = scheduleParam
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Catalog.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Feed.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Feed.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Feed.Reply.Delete.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Feed.Reply.Delete.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Feed.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Feed.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Feed.Reply.Log.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Feed.Reply.Log.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Feed.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Feed.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Create.ScheduleParam.IntervalType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "HOURLY": .hourly
            case "MONTHLY": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .hourly: "HOURLY"
        case .monthly: "MONTHLY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Create.ScheduleParam {
    public enum IntervalType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case hourly
        case monthly
        case other(String)
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Create.ScheduleParam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var uri: String?
        public var username: String?

        public init(password: String? = nil, uri: String? = nil, username: String? = nil) {
            self.password = password
            self.uri = uri
            self.username = username
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Create.UpdateMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCREMENTAL": .incremental
            case "OVERWRITE": .overwrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incremental: "INCREMENTAL"
        case .overwrite: "OVERWRITE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleParam: Hashable, Sendable, JSON.Coded {
        public var dayOfMonth: Int32?
        public var hour: Int32?
        public var intervalCount: Int32?
        public var intervalType: TikTokBusinessContracts2.Catalog.Feed.Request.Create.ScheduleParam.IntervalType?
        public var minute: Int32?
        public var source: TikTokBusinessContracts2.Catalog.Feed.Request.Create.ScheduleParam.Source?
        public var timezone: String?

        public init(
            dayOfMonth: Int32? = nil,
            hour: Int32? = nil,
            intervalCount: Int32? = nil,
            intervalType: TikTokBusinessContracts2.Catalog.Feed.Request.Create.ScheduleParam.IntervalType? = nil,
            minute: Int32? = nil,
            source: TikTokBusinessContracts2.Catalog.Feed.Request.Create.ScheduleParam.Source? = nil,
            timezone: String? = nil
        ) {
            self.dayOfMonth = dayOfMonth
            self.hour = hour
            self.intervalCount = intervalCount
            self.intervalType = intervalType
            self.minute = minute
            self.source = source
            self.timezone = timezone
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Create {
    public enum UpdateMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incremental
        case overwrite
        case other(String)
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var feedId: JSON?
        public var feedName: JSON?
        public var lastUpdateParam: JSON?
        public var nextUpdateTime: JSON?
        public var numberOfProducts: JSON?
        public var status: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            feedId: JSON? = nil,
            feedName: JSON? = nil,
            lastUpdateParam: JSON? = nil,
            nextUpdateTime: JSON? = nil,
            numberOfProducts: JSON? = nil,
            status: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.feedId = feedId
            self.feedName = feedName
            self.lastUpdateParam = lastUpdateParam
            self.nextUpdateTime = nextUpdateTime
            self.numberOfProducts = numberOfProducts
            self.status = status
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var feedId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(feedId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.feedId = feedId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var feedList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(feedList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.feedList = feedList
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.LogQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextInfo: Hashable, Sendable, JSON.Coded {
        public var appId: String?
        public var coreUserId: String?
        public var developerId: String?
        public var xForwardedFor: String?
        public var xRealIp: String?

        public init(appId: String? = nil, coreUserId: String? = nil, developerId: String? = nil, xForwardedFor: String? = nil, xRealIp: String? = nil) {
            self.appId = appId
            self.coreUserId = coreUserId
            self.developerId = developerId
            self.xForwardedFor = xForwardedFor
            self.xRealIp = xRealIp
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Reply.Log {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var feedLogs: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(feedLogs: JSON? = nil, additional: [String: JSON] = [:]) {
            self.feedLogs = feedLogs
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Update.ScheduleParam.IntervalType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "HOURLY": .hourly
            case "MONTHLY": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .hourly: "HOURLY"
        case .monthly: "MONTHLY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Update.ScheduleParam {
    public enum IntervalType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case hourly
        case monthly
        case other(String)
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Update.ScheduleParam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var uri: String?
        public var username: String?

        public init(password: String? = nil, uri: String? = nil, username: String? = nil) {
            self.password = password
            self.uri = uri
            self.username = username
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Update.UpdateMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCREMENTAL": .incremental
            case "OVERWRITE": .overwrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incremental: "INCREMENTAL"
        case .overwrite: "OVERWRITE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleParam: Hashable, Sendable, JSON.Coded {
        public var dayOfMonth: Int32?
        public var hour: Int32?
        public var intervalCount: Int32?
        public var intervalType: TikTokBusinessContracts2.Catalog.Feed.Request.Update.ScheduleParam.IntervalType?
        public var minute: Int32?
        public var source: TikTokBusinessContracts2.Catalog.Feed.Request.Update.ScheduleParam.Source?
        public var timezone: String?

        public init(
            dayOfMonth: Int32? = nil,
            hour: Int32? = nil,
            intervalCount: Int32? = nil,
            intervalType: TikTokBusinessContracts2.Catalog.Feed.Request.Update.ScheduleParam.IntervalType? = nil,
            minute: Int32? = nil,
            source: TikTokBusinessContracts2.Catalog.Feed.Request.Update.ScheduleParam.Source? = nil,
            timezone: String? = nil
        ) {
            self.dayOfMonth = dayOfMonth
            self.hour = hour
            self.intervalCount = intervalCount
            self.intervalType = intervalType
            self.minute = minute
            self.source = source
            self.timezone = timezone
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Request.Update {
    public enum UpdateMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incremental
        case overwrite
        case other(String)
    }
}

extension TikTokBusinessContracts2.Catalog.Feed.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var feedId: JSON?
        public var feedName: JSON?
        public var lastUpdateParam: JSON?
        public var nextUpdateTime: JSON?
        public var numberOfProducts: JSON?
        public var status: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            feedId: JSON? = nil,
            feedName: JSON? = nil,
            lastUpdateParam: JSON? = nil,
            nextUpdateTime: JSON? = nil,
            numberOfProducts: JSON? = nil,
            status: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.feedId = feedId
            self.feedName = feedName
            self.lastUpdateParam = lastUpdateParam
            self.nextUpdateTime = nextUpdateTime
            self.numberOfProducts = numberOfProducts
            self.status = status
            self.additional = additional
        }
    }
}
