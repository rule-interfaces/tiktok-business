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
    public struct Pixel: Pixel.Interface, Sendable {
        public protocol Interface {
            var event: TikTokBusinessContracts1.Pixel.Event { get }
            func batch(_ request: TikTokBusinessContracts1.Pixel.Request.Batch) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Reply.Batch
            func track(_ request: TikTokBusinessContracts1.Pixel.Request.Track) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Reply.Track
            func create(_ request: TikTokBusinessContracts1.Pixel.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Reply.Create
            func list(_ query: TikTokBusinessContracts1.Pixel.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Reply.List
            func update(_ request: TikTokBusinessContracts1.Pixel.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Pixel: HTTP.Interface {}

extension TikTokBusinessContracts1.Pixel.Batch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/pixel/batch"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Pixel.Request.Batch.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Pixel.Reply.Batch.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Pixel.Reply.Batch.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Pixel.Track: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/pixel/track"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Pixel.Request.Track.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Pixel.Reply.Track.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Pixel.Reply.Track.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Pixel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/pixel/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Pixel.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Pixel.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Pixel.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Pixel.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/pixel/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Pixel.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Pixel.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Pixel.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Pixel.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/pixel/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Pixel.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Pixel.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Pixel.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Pixel {
    public enum Request {}
}

extension TikTokBusinessContracts1.Pixel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
        public var batch: [TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue]
        public var pixelCode: String

        public init(batch: [TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue], pixelCode: String) {
            self.batch = batch
            self.pixelCode = pixelCode
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Track: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var pixelCode: String
        public var context: TikTokBusinessContracts1.Pixel.Request.Track.Context?
        public var eventId: String?
        public var properties: TikTokBusinessContracts1.Pixel.Request.Track.Properties?
        public var timestamp: String?

        public init(
            event: String,
            pixelCode: String,
            context: TikTokBusinessContracts1.Pixel.Request.Track.Context? = nil,
            eventId: String? = nil,
            properties: TikTokBusinessContracts1.Pixel.Request.Track.Properties? = nil,
            timestamp: String? = nil
        ) {
            self.event = event
            self.pixelCode = pixelCode
            self.context = context
            self.eventId = eventId
            self.properties = properties
            self.timestamp = timestamp
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var pixelName: String
        public var partnerName: String?
        public var pixelCategory: TikTokBusinessContracts1.Pixel.Request.Create.PixelCategory?

        public init(advertiserId: String, pixelName: String, partnerName: String? = nil, pixelCategory: TikTokBusinessContracts1.Pixel.Request.Create.PixelCategory? = nil) {
            self.advertiserId = advertiserId
            self.pixelName = pixelName
            self.partnerName = partnerName
            self.pixelCategory = pixelCategory
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var pixelId: String?
        public var code: String?
        public var name: String?
        public var orderBy: TikTokBusinessContracts1.Pixel.Request.ListQuery.OrderBy?
        public var filtering: JSON.Text<TikTokBusinessContracts1.Pixel.Request.ListQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            advertiserId: String,
            pixelId: String? = nil,
            code: String? = nil,
            name: String? = nil,
            orderBy: TikTokBusinessContracts1.Pixel.Request.ListQuery.OrderBy? = nil,
            filtering: JSON.Text<TikTokBusinessContracts1.Pixel.Request.ListQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.advertiserId = advertiserId
            self.pixelId = pixelId
            self.code = code
            self.name = name
            self.orderBy = orderBy
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var pixelId: String
        public var pixelName: String
        public var advancedMatchingFields: TikTokBusinessContracts1.Pixel.Request.Update.AdvancedMatchingFields?

        public init(advertiserId: String, pixelId: String, pixelName: String, advancedMatchingFields: TikTokBusinessContracts1.Pixel.Request.Update.AdvancedMatchingFields? = nil) {
            self.advertiserId = advertiserId
            self.pixelId = pixelId
            self.pixelName = pixelName
            self.advancedMatchingFields = advancedMatchingFields
        }
    }
}

extension TikTokBusinessContracts1.Pixel {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Pixel.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Pixel.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Track: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Pixel.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Pixel.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Pixel.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Pixel.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Pixel.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Reply {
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

extension TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ad: Hashable, Sendable, JSON.Coded {
        public var callback: String?

        public init(callback: String? = nil) {
            self.callback = callback
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Page: Hashable, Sendable, JSON.Coded {
        public var referrer: String?
        public var url: String?

        public init(referrer: String? = nil, url: String? = nil) {
            self.referrer = referrer
            self.url = url
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var externalId: String?
        public var phoneNumber: String?
        public var ttp: String?

        public init(email: String? = nil, externalId: String? = nil, phoneNumber: String? = nil, ttp: String? = nil) {
            self.email = email
            self.externalId = externalId
            self.phoneNumber = phoneNumber
            self.ttp = ttp
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Properties.Contents.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "product": .product
            case "product_group": .productGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .product: "product"
        case .productGroup: "product_group"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Properties.Contents {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case product
        case productGroup
        case other(String)
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contents: Hashable, Sendable, JSON.Coded {
        public var contentCategory: String?
        public var contentId: String?
        public var contentName: String?
        public var contentType: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Properties.Contents.ContentType?
        public var price: JSON.Decimal?
        public var quantity: Int64?
        public var status: String?

        public init(
            contentCategory: String? = nil,
            contentId: String? = nil,
            contentName: String? = nil,
            contentType: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Properties.Contents.ContentType? = nil,
            price: JSON.Decimal? = nil,
            quantity: Int64? = nil,
            status: String? = nil
        ) {
            self.contentCategory = contentCategory
            self.contentId = contentId
            self.contentName = contentName
            self.contentType = contentType
            self.price = price
            self.quantity = quantity
            self.status = status
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var ad: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context.Ad?
        public var ip: String?
        public var page: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context.Page?
        public var user: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context.User?
        public var userAgent: String?

        public init(
            ad: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context.Ad? = nil,
            ip: String? = nil,
            page: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context.Page? = nil,
            user: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context.User? = nil,
            userAgent: String? = nil
        ) {
            self.ad = ad
            self.ip = ip
            self.page = page
            self.user = user
            self.userAgent = userAgent
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var contents: [TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Properties.Contents]?
        public var currency: String?
        public var description: String?
        public var query: String?
        public var value: JSON.Decimal?

        public init(
            contents: [TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Properties.Contents]? = nil,
            currency: String? = nil,
            description: String? = nil,
            query: String? = nil,
            value: JSON.Decimal? = nil
        ) {
            self.contents = contents
            self.currency = currency
            self.description = description
            self.query = query
            self.value = value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Batch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchValue: Hashable, Sendable, JSON.Coded {
        public var context: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context?
        public var event: String?
        public var eventId: String?
        public var properties: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Properties?
        public var timestamp: String?
        public var type: String?

        public init(
            context: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Context? = nil,
            event: String? = nil,
            eventId: String? = nil,
            properties: TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue.Properties? = nil,
            timestamp: String? = nil,
            type: String? = nil
        ) {
            self.context = context
            self.event = event
            self.eventId = eventId
            self.properties = properties
            self.timestamp = timestamp
            self.type = type
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Track.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ad: Hashable, Sendable, JSON.Coded {
        public var callback: String?

        public init(callback: String? = nil) {
            self.callback = callback
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Track.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Page: Hashable, Sendable, JSON.Coded {
        public var referrer: String?
        public var url: String?

        public init(referrer: String? = nil, url: String? = nil) {
            self.referrer = referrer
            self.url = url
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Track.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var externalId: String?
        public var phoneNumber: String?
        public var ttp: String?

        public init(email: String? = nil, externalId: String? = nil, phoneNumber: String? = nil, ttp: String? = nil) {
            self.email = email
            self.externalId = externalId
            self.phoneNumber = phoneNumber
            self.ttp = ttp
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Track.Properties.Contents.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "product": .product
            case "product_group": .productGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .product: "product"
        case .productGroup: "product_group"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Track.Properties.Contents {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case product
        case productGroup
        case other(String)
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Track.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contents: Hashable, Sendable, JSON.Coded {
        public var contentCategory: String?
        public var contentId: String?
        public var contentName: String?
        public var contentType: TikTokBusinessContracts1.Pixel.Request.Track.Properties.Contents.ContentType?
        public var price: JSON.Decimal?
        public var quantity: Int64?
        public var status: String?

        public init(
            contentCategory: String? = nil,
            contentId: String? = nil,
            contentName: String? = nil,
            contentType: TikTokBusinessContracts1.Pixel.Request.Track.Properties.Contents.ContentType? = nil,
            price: JSON.Decimal? = nil,
            quantity: Int64? = nil,
            status: String? = nil
        ) {
            self.contentCategory = contentCategory
            self.contentId = contentId
            self.contentName = contentName
            self.contentType = contentType
            self.price = price
            self.quantity = quantity
            self.status = status
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Track {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var ad: TikTokBusinessContracts1.Pixel.Request.Track.Context.Ad?
        public var ip: String?
        public var page: TikTokBusinessContracts1.Pixel.Request.Track.Context.Page?
        public var user: TikTokBusinessContracts1.Pixel.Request.Track.Context.User?
        public var userAgent: String?

        public init(
            ad: TikTokBusinessContracts1.Pixel.Request.Track.Context.Ad? = nil,
            ip: String? = nil,
            page: TikTokBusinessContracts1.Pixel.Request.Track.Context.Page? = nil,
            user: TikTokBusinessContracts1.Pixel.Request.Track.Context.User? = nil,
            userAgent: String? = nil
        ) {
            self.ad = ad
            self.ip = ip
            self.page = page
            self.user = user
            self.userAgent = userAgent
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Track {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var contents: [TikTokBusinessContracts1.Pixel.Request.Track.Properties.Contents]?
        public var currency: String?
        public var description: String?
        public var query: String?
        public var value: JSON.Decimal?

        public init(
            contents: [TikTokBusinessContracts1.Pixel.Request.Track.Properties.Contents]? = nil,
            currency: String? = nil,
            description: String? = nil,
            query: String? = nil,
            value: JSON.Decimal? = nil
        ) {
            self.contents = contents
            self.currency = currency
            self.description = description
            self.query = query
            self.value = value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Create.PixelCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTACTS": .contacts
            case "CUSTOMIZE_EVENTS": .customizeEvents
            case "FILLING_FORM": .fillingForm
            case "LANDING_PAGE": .landingPage
            case "ONLINE_STORE": .onlineStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contacts: "CONTACTS"
        case .customizeEvents: "CUSTOMIZE_EVENTS"
        case .fillingForm: "FILLING_FORM"
        case .landingPage: "LANDING_PAGE"
        case .onlineStore: "ONLINE_STORE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Create {
    public enum PixelCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contacts
        case customizeEvents
        case fillingForm
        case landingPage
        case onlineStore
        case other(String)
    }
}

extension TikTokBusinessContracts1.Pixel.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advancedMatchingFields: JSON?
        public var partnerName: JSON?
        public var pixelCategory: JSON?
        public var pixelCode: JSON?
        public var pixelId: JSON?
        public var pixelName: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            advancedMatchingFields: JSON? = nil,
            partnerName: JSON? = nil,
            pixelCategory: JSON? = nil,
            pixelCode: JSON? = nil,
            pixelId: JSON? = nil,
            pixelName: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.advancedMatchingFields = advancedMatchingFields
            self.partnerName = partnerName
            self.pixelCategory = pixelCategory
            self.pixelCode = pixelCode
            self.pixelId = pixelId
            self.pixelName = pixelName
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Pixel.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case latestCreate = "LATEST_CREATE"
        case earliestCreate = "EARLIEST_CREATE"
    }
}

extension TikTokBusinessContracts1.Pixel.Request.ListQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var availableForCatalogOnly: Bool?

        public init(availableForCatalogOnly: Bool? = nil) {
            self.availableForCatalogOnly = availableForCatalogOnly
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var pageInfo: JSON?
        public var pixels: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(pageInfo: JSON? = nil, pixels: JSON? = nil, additional: [String: JSON] = [:]) {
            self.pageInfo = pageInfo
            self.pixels = pixels
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Pixel.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedMatchingFields: Hashable, Sendable, JSON.Coded {
        public var email: Bool?
        public var phoneNumber: Bool?

        public init(email: Bool? = nil, phoneNumber: Bool? = nil) {
            self.email = email
            self.phoneNumber = phoneNumber
        }
    }
}
