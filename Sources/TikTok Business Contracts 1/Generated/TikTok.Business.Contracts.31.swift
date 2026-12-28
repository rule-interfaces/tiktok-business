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

extension TikTokBusinessContracts1.Campaign.GmvMax {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Session: Session.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Create
            func delete(
                _ request: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Delete
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Delete
            func get(_ query: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Get
            func list(_ query: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.List
            func update(
                _ request: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session: HTTP.Interface {}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/campaign/gmv_max/session/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/campaign/gmv_max/session/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/campaign/gmv_max/session/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.GetQuery.self).minimum(1, "session_ids") { $0.sessionIds.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/campaign/gmv_max/session/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/campaign/gmv_max/session/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session {
    public enum Request {}
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var campaignId: String
        public var session: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session
        public var storeId: String

        public init(advertiserId: String, campaignId: String, session: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session, storeId: String) {
            self.advertiserId = advertiserId
            self.campaignId = campaignId
            self.session = session
            self.storeId = storeId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var sessionId: String

        public init(advertiserId: String, sessionId: String) {
            self.advertiserId = advertiserId
            self.sessionId = sessionId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var sessionIds: JSON.Text<[String]>

        public init(advertiserId: String, sessionIds: JSON.Text<[String]>) {
            self.advertiserId = advertiserId
            self.sessionIds = sessionIds
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var campaignId: String
        public var advertiserId: String

        public init(campaignId: String, advertiserId: String) {
            self.campaignId = campaignId
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var campaignId: String
        public var session: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update.Session
        public var sessionId: String
        public var storeId: String

        public init(advertiserId: String, campaignId: String, session: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update.Session, sessionId: String, storeId: String) {
            self.advertiserId = advertiserId
            self.campaignId = campaignId
            self.session = session
            self.sessionId = sessionId
            self.storeId = storeId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply {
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

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply {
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

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session.BidType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_BID": .noBid
            case "CREATIVE_NO_BID": .creativeNoBid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noBid: "NO_BID"
        case .creativeNoBid: "CREATIVE_NO_BID"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session.ScheduleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULE_FROM_NOW": .scheduleFromNow
            case "SCHEDULE_START_END": .scheduleStartEnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduleFromNow: "SCHEDULE_FROM_NOW"
        case .scheduleStartEnd: "SCHEDULE_START_END"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session {
    public enum BidType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noBid
        case creativeNoBid
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductList: Hashable, Sendable, JSON.Coded {
        public var spuId: String

        public init(spuId: String) {
            self.spuId = spuId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduleFromNow
        case scheduleStartEnd
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        public var budget: JSON.Decimal
        public var productList: [TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session.ProductList]
        public var bidType: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session.BidType?
        public var itemId: String?
        public var scheduleEndTime: String?
        public var scheduleStartTime: String?
        public var scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session.ScheduleType?

        public init(
            budget: JSON.Decimal,
            productList: [TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session.ProductList],
            bidType: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session.BidType? = nil,
            itemId: String? = nil,
            scheduleEndTime: String? = nil,
            scheduleStartTime: String? = nil,
            scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session.ScheduleType? = nil
        ) {
            self.budget = budget
            self.productList = productList
            self.bidType = bidType
            self.itemId = itemId
            self.scheduleEndTime = scheduleEndTime
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var sessionId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(sessionId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.sessionId = sessionId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var sessionList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(sessionList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.sessionList = sessionList
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var sessionList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(sessionList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.sessionList = sessionList
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update.Session.ScheduleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULE_FROM_NOW": .scheduleFromNow
            case "SCHEDULE_START_END": .scheduleStartEnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduleFromNow: "SCHEDULE_FROM_NOW"
        case .scheduleStartEnd: "SCHEDULE_START_END"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update.Session {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduleFromNow
        case scheduleStartEnd
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        public var budget: JSON.Decimal?
        public var scheduleEndTime: String?
        public var scheduleStartTime: String?
        public var scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update.Session.ScheduleType?

        public init(
            budget: JSON.Decimal? = nil,
            scheduleEndTime: String? = nil,
            scheduleStartTime: String? = nil,
            scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update.Session.ScheduleType? = nil
        ) {
            self.budget = budget
            self.scheduleEndTime = scheduleEndTime
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
        }
    }
}
