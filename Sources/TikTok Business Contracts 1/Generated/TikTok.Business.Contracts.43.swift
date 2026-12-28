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

extension TikTokBusinessContracts1.Pixel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Event: Event.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TikTokBusinessContracts1.Pixel.Event.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Event.Reply.Create
            func delete(_ request: TikTokBusinessContracts1.Pixel.Event.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Event.Reply.Delete
            func stats(_ query: TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Event.Reply.Stats
            func update(_ request: TikTokBusinessContracts1.Pixel.Event.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Event.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event: HTTP.Interface {}

extension TikTokBusinessContracts1.Pixel.Event.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/pixel/event/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Pixel.Event.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Pixel.Event.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Pixel.Event.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/pixel/event/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Pixel.Event.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Pixel.Event.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Pixel.Event.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Stats: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/pixel/event/stats"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Pixel.Event.Reply.Stats.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Pixel.Event.Reply.Stats.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/pixel/event/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Pixel.Event.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Pixel.Event.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Pixel.Event.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Pixel.Event {
    public enum Request {}
}

extension TikTokBusinessContracts1.Pixel.Event.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var pixelEvents: [TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents]
        public var pixelId: String

        public init(advertiserId: String, pixelEvents: [TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents], pixelId: String) {
            self.advertiserId = advertiserId
            self.pixelEvents = pixelEvents
            self.pixelId = pixelId
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var eventId: String

        public init(advertiserId: String, eventId: String) {
            self.advertiserId = advertiserId
            self.eventId = eventId
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StatsQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var pixelIds: JSON.Text<[String]>
        public var dateRange: JSON.Text<TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery.DateRange>

        public init(advertiserId: String, pixelIds: JSON.Text<[String]>, dateRange: JSON.Text<TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery.DateRange>) {
            self.advertiserId = advertiserId
            self.pixelIds = pixelIds
            self.dateRange = dateRange
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var eventId: String
        public var currency: TikTokBusinessContracts1.Pixel.Event.Request.Update.Currency?
        public var currencyValue: String?
        public var eventName: String?

        public init(advertiserId: String, eventId: String, currency: TikTokBusinessContracts1.Pixel.Event.Request.Update.Currency? = nil, currencyValue: String? = nil, eventName: String? = nil) {
            self.advertiserId = advertiserId
            self.eventId = eventId
            self.currency = currency
            self.currencyValue = currencyValue
            self.eventName = eventName
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Pixel.Event.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Pixel.Event.Reply {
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

extension TikTokBusinessContracts1.Pixel.Event.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Pixel.Event.Reply.Stats.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Pixel.Event.Reply.Stats.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Reply {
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

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USD": .usd
            case "JPY": .jpy
            case "INR": .inr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usd: "USD"
        case .jpy: "JPY"
        case .inr: "INR"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD_BILLING": .addBilling
            case "BUTTON": .button
            case "CONSULT": .consult
            case "DOWNLOAD_BUTTON": .downloadButton
            case "DOWNLOAD_DETAIL": .downloadDetail
            case "DOWNLOAD_START": .downloadStart
            case "FORM": .form
            case "FORM_BUTTON": .formButton
            case "FORM_DETAIL": .formDetail
            case "INITIATE_ORDER": .initiateOrder
            case "ON_WEB_ADD_TO_WISHLIST": .onWebAddToWishlist
            case "ON_WEB_CART": .onWebCart
            case "ON_WEB_DETAIL": .onWebDetail
            case "ON_WEB_ORDER": .onWebOrder
            case "ON_WEB_REGISTER": .onWebRegister
            case "ON_WEB_SEARCH": .onWebSearch
            case "ON_WEB_SUBSCRIBE": .onWebSubscribe
            case "PAGE_VIEW": .pageView
            case "PHONE": .phone
            case "PHONE_BUTTON": .phoneButton
            case "PHONE_DETAIL": .phoneDetail
            case "SHOPPING": .shopping
            case "VIEW": .view
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addBilling: "ADD_BILLING"
        case .button: "BUTTON"
        case .consult: "CONSULT"
        case .downloadButton: "DOWNLOAD_BUTTON"
        case .downloadDetail: "DOWNLOAD_DETAIL"
        case .downloadStart: "DOWNLOAD_START"
        case .form: "FORM"
        case .formButton: "FORM_BUTTON"
        case .formDetail: "FORM_DETAIL"
        case .initiateOrder: "INITIATE_ORDER"
        case .onWebAddToWishlist: "ON_WEB_ADD_TO_WISHLIST"
        case .onWebCart: "ON_WEB_CART"
        case .onWebDetail: "ON_WEB_DETAIL"
        case .onWebOrder: "ON_WEB_ORDER"
        case .onWebRegister: "ON_WEB_REGISTER"
        case .onWebSearch: "ON_WEB_SEARCH"
        case .onWebSubscribe: "ON_WEB_SUBSCRIBE"
        case .pageView: "PAGE_VIEW"
        case .phone: "PHONE"
        case .phoneButton: "PHONE_BUTTON"
        case .phoneDetail: "PHONE_DETAIL"
        case .shopping: "SHOPPING"
        case .view: "VIEW"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPERATORTYPE_CONTAINS": .operatortypeContains
            case "OPERATORTYPE_EQUALS": .operatortypeEquals
            case "OPERATORTYPE_DOES_NOT_EQUAL": .operatortypeDoesNotEqual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operatortypeContains: "OPERATORTYPE_CONTAINS"
        case .operatortypeEquals: "OPERATORTYPE_EQUALS"
        case .operatortypeDoesNotEqual: "OPERATORTYPE_DOES_NOT_EQUAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules.Trigger {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRIGGERTYPE_CLICK": .triggertypeClick
            case "TRIGGERTYPE_PAGEVIEW": .triggertypePageview
            case "TRIGGERTYPE_ELEMENT_SHOW": .triggertypeElementShow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .triggertypeClick: "TRIGGERTYPE_CLICK"
        case .triggertypePageview: "TRIGGERTYPE_PAGEVIEW"
        case .triggertypeElementShow: "TRIGGERTYPE_ELEMENT_SHOW"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules.Variable {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAGE_URL": .pageUrl
            case "PAGE_HOSTNAME": .pageHostname
            case "PAGE_PATH": .pagePath
            case "ELEMENT": .element
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pageUrl: "PAGE_URL"
        case .pageHostname: "PAGE_HOSTNAME"
        case .pagePath: "PAGE_PATH"
        case .element: "ELEMENT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operatortypeContains
        case operatortypeEquals
        case operatortypeDoesNotEqual
        case other(String)
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules {
    public enum Trigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case triggertypeClick
        case triggertypePageview
        case triggertypeElementShow
        case other(String)
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules {
    public enum Variable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pageUrl
        case pageHostname
        case pagePath
        case element
        case other(String)
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.StatisticType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONCE": .once
            case "EVERY_TIME": .everyTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .once: "ONCE"
        case .everyTime: "EVERY_TIME"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usd
        case jpy
        case inr
        case other(String)
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addBilling
        case button
        case consult
        case downloadButton
        case downloadDetail
        case downloadStart
        case form
        case formButton
        case formDetail
        case initiateOrder
        case onWebAddToWishlist
        case onWebCart
        case onWebDetail
        case onWebOrder
        case onWebRegister
        case onWebSearch
        case onWebSubscribe
        case pageView
        case phone
        case phoneButton
        case phoneDetail
        case shopping
        case view
        case other(String)
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var `operator`: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules.Operator
        public var trigger: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules.Trigger
        public var value: String
        public var variable: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules.Variable

        public init(
            operator: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules.Operator,
            trigger: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules.Trigger,
            value: String,
            variable: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules.Variable
        ) {
            self.`operator` = `operator`
            self.trigger = trigger
            self.value = value
            self.variable = variable
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents {
    public enum StatisticType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case once
        case everyTime
        case other(String)
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixelEvents: Hashable, Sendable, JSON.Coded {
        public var currency: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Currency?
        public var currencyValue: String?
        public var eventCode: String?
        public var eventId: String?
        public var eventName: String?
        public var eventType: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.EventType?
        public var rules: [TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules]?
        public var statisticType: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.StatisticType?

        public init(
            currency: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Currency? = nil,
            currencyValue: String? = nil,
            eventCode: String? = nil,
            eventId: String? = nil,
            eventName: String? = nil,
            eventType: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.EventType? = nil,
            rules: [TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.Rules]? = nil,
            statisticType: TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents.StatisticType? = nil
        ) {
            self.currency = currency
            self.currencyValue = currencyValue
            self.eventCode = eventCode
            self.eventId = eventId
            self.eventName = eventName
            self.eventType = eventType
            self.rules = rules
            self.statisticType = statisticType
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateRange: Hashable, Sendable, JSON.Coded {
        public var endDate: String
        public var startDate: String

        public init(endDate: String, startDate: String) {
            self.endDate = endDate
            self.startDate = startDate
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Reply.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Update.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USD": .usd
            case "JPY": .jpy
            case "INR": .inr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usd: "USD"
        case .jpy: "JPY"
        case .inr: "INR"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Event.Request.Update {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usd
        case jpy
        case inr
        case other(String)
    }
}
