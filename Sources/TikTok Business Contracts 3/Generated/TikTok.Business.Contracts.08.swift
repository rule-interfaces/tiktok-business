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

extension TikTokBusinessContracts3.SmartPlus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ad: Ad.Interface, Sendable {
        public protocol Interface {
            var materialStatus: TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus { get }
            var status: TikTokBusinessContracts3.SmartPlus.Ad.Status { get }
            func appeal(_ request: TikTokBusinessContracts3.SmartPlus.Ad.Request.Appeal) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Reply.Appeal
            func create(_ request: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Reply.Create
            func get(_ query: TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Reply.Get
            func reviewInfo(_ query: TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Reply.ReviewInfo
            func update(_ request: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Reply.Update
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad: HTTP.Interface {}

extension TikTokBusinessContracts3.SmartPlus.Ad.Appeal: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/smart_plus/ad/appeal"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.SmartPlus.Ad.Request.Appeal.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Ad.Reply.Appeal.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Ad.Reply.Appeal.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/smart_plus/ad/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Ad.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Ad.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/smart_plus/ad/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Ad.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Ad.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.ReviewInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/smart_plus/ad/review_info"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery.self).minimum(1, "smart_plus_ad_ids") { $0.smartPlusAdIds.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Ad.Reply.ReviewInfo.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Ad.Reply.ReviewInfo.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/smart_plus/ad/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Ad.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Ad.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad {
    public enum Request {}
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Appeal: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var smartPlusAdId: String
        public var appealReason: String?
        public var attachmentList: [String]?

        public init(advertiserId: String, smartPlusAdId: String, appealReason: String? = nil, attachmentList: [String]? = nil) {
            self.advertiserId = advertiserId
            self.smartPlusAdId = smartPlusAdId
            self.appealReason = appealReason
            self.attachmentList = attachmentList
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var adName: String
        public var adgroupId: String
        public var advertiserId: String
        public var adConfiguration: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration?
        public var adTextList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdTextList]?
        public var autoMessageList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AutoMessageList]?
        public var callToActionList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CallToActionList]?
        public var creativeList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList]?
        public var deeplinkList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.DeeplinkList]?
        public var interactiveAddOnList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.InteractiveAddOnList]?
        public var landingPageUrlList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.LandingPageUrlList]?
        public var operationStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.OperationStatus?
        public var pageList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.PageList]?

        public init(
            adName: String,
            adgroupId: String,
            advertiserId: String,
            adConfiguration: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration? = nil,
            adTextList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdTextList]? = nil,
            autoMessageList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AutoMessageList]? = nil,
            callToActionList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CallToActionList]? = nil,
            creativeList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList]? = nil,
            deeplinkList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.DeeplinkList]? = nil,
            interactiveAddOnList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.InteractiveAddOnList]? = nil,
            landingPageUrlList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.LandingPageUrlList]? = nil,
            operationStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.OperationStatus? = nil,
            pageList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.PageList]? = nil
        ) {
            self.adName = adName
            self.adgroupId = adgroupId
            self.advertiserId = advertiserId
            self.adConfiguration = adConfiguration
            self.adTextList = adTextList
            self.autoMessageList = autoMessageList
            self.callToActionList = callToActionList
            self.creativeList = creativeList
            self.deeplinkList = deeplinkList
            self.interactiveAddOnList = interactiveAddOnList
            self.landingPageUrlList = landingPageUrlList
            self.operationStatus = operationStatus
            self.pageList = pageList
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?
        public var fields: JSON.Text<[String]>?

        public init(
            advertiserId: String,
            filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            fields: JSON.Text<[String]>? = nil
        ) {
            self.advertiserId = advertiserId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
            self.fields = fields
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReviewInfoQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var smartPlusAdIds: JSON.Text<[String]>
        public var extraInfoSetting: JSON.Text<TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery.ExtraInfoSetting>?
        public var lang: String?
        public var contextInfo: JSON.Text<TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery.ContextInfo>?

        public init(
            advertiserId: String,
            smartPlusAdIds: JSON.Text<[String]>,
            extraInfoSetting: JSON.Text<TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery.ExtraInfoSetting>? = nil,
            lang: String? = nil,
            contextInfo: JSON.Text<TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery.ContextInfo>? = nil
        ) {
            self.advertiserId = advertiserId
            self.smartPlusAdIds = smartPlusAdIds
            self.extraInfoSetting = extraInfoSetting
            self.lang = lang
            self.contextInfo = contextInfo
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var smartPlusAdId: String
        public var adConfiguration: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration?
        public var adName: String?
        public var adTextList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdTextList]?
        public var callToActionList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CallToActionList]?
        public var creativeList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList]?
        public var deeplinkList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.DeeplinkList]?
        public var interactiveAddOnList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.InteractiveAddOnList]?
        public var landingPageUrlList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.LandingPageUrlList]?
        public var pageList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.PageList]?

        public init(
            advertiserId: String,
            smartPlusAdId: String,
            adConfiguration: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration? = nil,
            adName: String? = nil,
            adTextList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdTextList]? = nil,
            callToActionList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CallToActionList]? = nil,
            creativeList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList]? = nil,
            deeplinkList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.DeeplinkList]? = nil,
            interactiveAddOnList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.InteractiveAddOnList]? = nil,
            landingPageUrlList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.LandingPageUrlList]? = nil,
            pageList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.PageList]? = nil
        ) {
            self.advertiserId = advertiserId
            self.smartPlusAdId = smartPlusAdId
            self.adConfiguration = adConfiguration
            self.adName = adName
            self.adTextList = adTextList
            self.callToActionList = callToActionList
            self.creativeList = creativeList
            self.deeplinkList = deeplinkList
            self.interactiveAddOnList = interactiveAddOnList
            self.landingPageUrlList = landingPageUrlList
            self.pageList = pageList
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad {
    public enum Reply {}
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Appeal: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts3.SmartPlus.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Ad.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Ad.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Ad.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Ad.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewInfo: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Ad.Reply.ReviewInfo.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Ad.Reply.ReviewInfo.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Ad.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Ad.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.AutoDisclaimerTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISCOUNT": .discount
            case "EMISSION": .emission
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discount: "DISCOUNT"
        case .emission: "EMISSION"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.DarkPostStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OFF": .off
            case "ON": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "OFF"
        case .on: "ON"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.EndCardCta {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOK_NOW": .bookNow
            case "CONTACT_US": .contactUs
            case "LEARN_MORE": .learnMore
            case "ORDER_NOW": .orderNow
            case "READ_MORE": .readMore
            case "SEARCH_INVENTORY": .searchInventory
            case "SHOP_NOW": .shopNow
            case "SIGN_UP": .signUp
            case "VIEW_MORE": .viewMore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bookNow: "BOOK_NOW"
        case .contactUs: "CONTACT_US"
        case .learnMore: "LEARN_MORE"
        case .orderNow: "ORDER_NOW"
        case .readMore: "READ_MORE"
        case .searchInventory: "SEARCH_INVENTORY"
        case .shopNow: "SHOP_NOW"
        case .signUp: "SIGN_UP"
        case .viewMore: "VIEW_MORE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.FallbackType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_INSTALL": .appInstall
            case "UNSET": .unset
            case "WEBSITE": .website
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appInstall: "APP_INSTALL"
        case .unset: "UNSET"
        case .website: "WEBSITE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.ProductDisplayFieldList {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADDRESS_CITY": .addressCity
            case "DEALER_NAME": .dealerName
            case "EXTERIOR_COLOR": .exteriorColor
            case "MAKE": .make
            case "MILEAGE": .mileage
            case "MODEL": .model
            case "PRICE": .price
            case "SALE_PRICE": .salePrice
            case "TRIM": .trim
            case "VEHICLE_STATE": .vehicleState
            case "YEAR": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addressCity: "ADDRESS_CITY"
        case .dealerName: "DEALER_NAME"
        case .exteriorColor: "EXTERIOR_COLOR"
        case .make: "MAKE"
        case .mileage: "MILEAGE"
        case .model: "MODEL"
        case .price: "PRICE"
        case .salePrice: "SALE_PRICE"
        case .trim: "TRIM"
        case .vehicleState: "VEHICLE_STATE"
        case .year: "YEAR"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.ProductSpecificType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "CUSTOMIZED_PRODUCTS": .customizedProducts
            case "PRODUCT_SET": .productSet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .customizedProducts: "CUSTOMIZED_PRODUCTS"
        case .productSet: "PRODUCT_SET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration {
    public enum AutoDisclaimerTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discount
        case emission
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration {
    public enum DarkPostStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration {
    public enum EndCardCta: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bookNow
        case contactUs
        case learnMore
        case orderNow
        case readMore
        case searchInventory
        case shopNow
        case signUp
        case viewMore
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration {
    public enum FallbackType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appInstall
        case unset
        case website
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneInfo: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String?
        public var phoneRegionCallingCode: String?
        public var phoneRegionCode: String?

        public init(phoneNumber: String? = nil, phoneRegionCallingCode: String? = nil, phoneRegionCode: String? = nil) {
            self.phoneNumber = phoneNumber
            self.phoneRegionCallingCode = phoneRegionCallingCode
            self.phoneRegionCode = phoneRegionCode
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration {
    public enum ProductDisplayFieldList: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addressCity
        case dealerName
        case exteriorColor
        case make
        case mileage
        case model
        case price
        case salePrice
        case trim
        case vehicleState
        case year
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration {
    public enum ProductSpecificType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case customizedProducts
        case productSet
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingInfo: Hashable, Sendable, JSON.Coded {
        public var clickTrackingUrl: String?
        public var impressionTrackingUrl: String?
        public var trackingAppId: String?
        public var trackingMessageEventSetId: String?

        public init(clickTrackingUrl: String? = nil, impressionTrackingUrl: String? = nil, trackingAppId: String? = nil, trackingMessageEventSetId: String? = nil) {
            self.clickTrackingUrl = clickTrackingUrl
            self.impressionTrackingUrl = impressionTrackingUrl
            self.trackingAppId = trackingAppId
            self.trackingMessageEventSetId = trackingMessageEventSetId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UtmParams: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CallToActionList.CallToAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPLY_NOW": .applyNow
            case "BOOK_NOW": .bookNow
            case "CALL_NOW": .callNow
            case "CHECK_AVAILABILITY": .checkAvailability
            case "CONTACT_US": .contactUs
            case "DOWNLOAD_NOW": .downloadNow
            case "EXPERIENCE_NOW": .experienceNow
            case "GET_QUOTE": .getQuote
            case "GET_SHOWTIMES": .getShowtimes
            case "GET_TICKETS_NOW": .getTicketsNow
            case "INSTALL_NOW": .installNow
            case "INTERESTED": .interested
            case "JOIN_THIS_HASHTAG": .joinThisHashtag
            case "LEARN_MORE": .learnMore
            case "LISTEN_NOW": .listenNow
            case "ORDER_NOW": .orderNow
            case "PLAY_GAME": .playGame
            case "PREORDER_NOW": .preorderNow
            case "READ_MORE": .readMore
            case "SEND_MESSAGE": .sendMessage
            case "SHOOT_WITH_THIS_EFFECT": .shootWithThisEffect
            case "SHOP_NOW": .shopNow
            case "SIGN_UP": .signUp
            case "SUBSCRIBE": .subscribe
            case "VIEW_NOW": .viewNow
            case "VIEW_PROFILE": .viewProfile
            case "VIEW_VIDEO_WITH_THIS_EFFECT": .viewVideoWithThisEffect
            case "VISIT_STORE": .visitStore
            case "WATCH_LIVE": .watchLive
            case "WATCH_NOW": .watchNow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applyNow: "APPLY_NOW"
        case .bookNow: "BOOK_NOW"
        case .callNow: "CALL_NOW"
        case .checkAvailability: "CHECK_AVAILABILITY"
        case .contactUs: "CONTACT_US"
        case .downloadNow: "DOWNLOAD_NOW"
        case .experienceNow: "EXPERIENCE_NOW"
        case .getQuote: "GET_QUOTE"
        case .getShowtimes: "GET_SHOWTIMES"
        case .getTicketsNow: "GET_TICKETS_NOW"
        case .installNow: "INSTALL_NOW"
        case .interested: "INTERESTED"
        case .joinThisHashtag: "JOIN_THIS_HASHTAG"
        case .learnMore: "LEARN_MORE"
        case .listenNow: "LISTEN_NOW"
        case .orderNow: "ORDER_NOW"
        case .playGame: "PLAY_GAME"
        case .preorderNow: "PREORDER_NOW"
        case .readMore: "READ_MORE"
        case .sendMessage: "SEND_MESSAGE"
        case .shootWithThisEffect: "SHOOT_WITH_THIS_EFFECT"
        case .shopNow: "SHOP_NOW"
        case .signUp: "SIGN_UP"
        case .subscribe: "SUBSCRIBE"
        case .viewNow: "VIEW_NOW"
        case .viewProfile: "VIEW_PROFILE"
        case .viewVideoWithThisEffect: "VIEW_VIDEO_WITH_THIS_EFFECT"
        case .visitStore: "VISIT_STORE"
        case .watchLive: "WATCH_LIVE"
        case .watchNow: "WATCH_NOW"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CallToActionList {
    public enum CallToAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applyNow
        case bookNow
        case callNow
        case checkAvailability
        case contactUs
        case downloadNow
        case experienceNow
        case getQuote
        case getShowtimes
        case getTicketsNow
        case installNow
        case interested
        case joinThisHashtag
        case learnMore
        case listenNow
        case orderNow
        case playGame
        case preorderNow
        case readMore
        case sendMessage
        case shootWithThisEffect
        case shopNow
        case signUp
        case subscribe
        case viewNow
        case viewProfile
        case viewVideoWithThisEffect
        case visitStore
        case watchLive
        case watchNow
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.AdFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAROUSEL_ADS": .carouselAds
            case "CATALOG_CAROUSEL": .catalogCarousel
            case "SINGLE_VIDEO": .singleVideo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .carouselAds: "CAROUSEL_ADS"
        case .catalogCarousel: "CATALOG_CAROUSEL"
        case .singleVideo: "SINGLE_VIDEO"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.AigcDisclosureType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_DECLARED": .notDeclared
            case "SELF_DISCLOSURE": .selfDisclosure
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notDeclared: "NOT_DECLARED"
        case .selfDisclosure: "SELF_DISCLOSURE"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "BC_AUTH_TT": .bcAuthTt
            case "CUSTOMIZED_USER": .customizedUser
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .bcAuthTt: "BC_AUTH_TT"
        case .customizedUser: "CUSTOMIZED_USER"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo {
    public enum AdFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carouselAds
        case catalogCarousel
        case singleVideo
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo {
    public enum AigcDisclosureType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notDeclared
        case selfDisclosure
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case bcAuthTt
        case customizedUser
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageInfo: Hashable, Sendable, JSON.Coded {
        public var webUri: String

        public init(webUri: String) {
            self.webUri = webUri
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MusicInfo: Hashable, Sendable, JSON.Coded {
        public var musicId: String

        public init(musicId: String) {
            self.musicId = musicId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoInfo: Hashable, Sendable, JSON.Coded {
        public var videoId: String
        public var fileName: String?

        public init(videoId: String, fileName: String? = nil) {
            self.videoId = videoId
            self.fileName = fileName
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreativeInfo: Hashable, Sendable, JSON.Coded {
        public var adFormat: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.AdFormat
        public var aigcDisclosureType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.AigcDisclosureType?
        public var identityAuthorizedBcId: String?
        public var identityId: String?
        public var identityType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.IdentityType?
        public var imageInfo: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.ImageInfo]?
        public var musicInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.MusicInfo?
        public var tiktokItemId: String?
        public var videoInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.VideoInfo?

        public init(
            adFormat: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.AdFormat,
            aigcDisclosureType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.AigcDisclosureType? = nil,
            identityAuthorizedBcId: String? = nil,
            identityId: String? = nil,
            identityType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.IdentityType? = nil,
            imageInfo: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.ImageInfo]? = nil,
            musicInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.MusicInfo? = nil,
            tiktokItemId: String? = nil,
            videoInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo.VideoInfo? = nil
        ) {
            self.adFormat = adFormat
            self.aigcDisclosureType = aigcDisclosureType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityId = identityId
            self.identityType = identityType
            self.imageInfo = imageInfo
            self.musicInfo = musicInfo
            self.tiktokItemId = tiktokItemId
            self.videoInfo = videoInfo
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.DeeplinkList.DeeplinkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFERRED_DEEPLINK": .deferredDeeplink
            case "NORMAL": .normal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deferredDeeplink: "DEFERRED_DEEPLINK"
        case .normal: "NORMAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.DeeplinkList {
    public enum DeeplinkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deferredDeeplink
        case normal
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.OperationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENABLE": .enable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enable: "ENABLE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdConfiguration: Hashable, Sendable, JSON.Coded {
        public var autoDisclaimerTypes: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.AutoDisclaimerTypes]?
        public var callToActionId: String?
        public var catalogCreativeToggle: Bool?
        public var darkPostStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.DarkPostStatus?
        public var endCardCta: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.EndCardCta?
        public var fallbackType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.FallbackType?
        public var identityId: String?
        public var identityType: String?
        public var phoneInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.PhoneInfo?
        public var productDisplayFieldList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.ProductDisplayFieldList]?
        public var productIds: [String]?
        public var productSetId: String?
        public var productSpecificType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.ProductSpecificType?
        public var trackingInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.TrackingInfo?
        public var utmParams: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.UtmParams]?

        public init(
            autoDisclaimerTypes: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.AutoDisclaimerTypes]? = nil,
            callToActionId: String? = nil,
            catalogCreativeToggle: Bool? = nil,
            darkPostStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.DarkPostStatus? = nil,
            endCardCta: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.EndCardCta? = nil,
            fallbackType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.FallbackType? = nil,
            identityId: String? = nil,
            identityType: String? = nil,
            phoneInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.PhoneInfo? = nil,
            productDisplayFieldList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.ProductDisplayFieldList]? = nil,
            productIds: [String]? = nil,
            productSetId: String? = nil,
            productSpecificType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.ProductSpecificType? = nil,
            trackingInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.TrackingInfo? = nil,
            utmParams: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration.UtmParams]? = nil
        ) {
            self.autoDisclaimerTypes = autoDisclaimerTypes
            self.callToActionId = callToActionId
            self.catalogCreativeToggle = catalogCreativeToggle
            self.darkPostStatus = darkPostStatus
            self.endCardCta = endCardCta
            self.fallbackType = fallbackType
            self.identityId = identityId
            self.identityType = identityType
            self.phoneInfo = phoneInfo
            self.productDisplayFieldList = productDisplayFieldList
            self.productIds = productIds
            self.productSetId = productSetId
            self.productSpecificType = productSpecificType
            self.trackingInfo = trackingInfo
            self.utmParams = utmParams
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdTextList: Hashable, Sendable, JSON.Coded {
        public var adText: String

        public init(adText: String) {
            self.adText = adText
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoMessageList: Hashable, Sendable, JSON.Coded {
        public var autoMessageId: String?

        public init(autoMessageId: String? = nil) {
            self.autoMessageId = autoMessageId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallToActionList: Hashable, Sendable, JSON.Coded {
        public var callToAction: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CallToActionList.CallToAction

        public init(callToAction: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CallToActionList.CallToAction) {
            self.callToAction = callToAction
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreativeList: Hashable, Sendable, JSON.Coded {
        public var creativeInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo

        public init(creativeInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList.CreativeInfo) {
            self.creativeInfo = creativeInfo
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeeplinkList: Hashable, Sendable, JSON.Coded {
        public var deeplink: String?
        public var deeplinkType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.DeeplinkList.DeeplinkType?

        public init(deeplink: String? = nil, deeplinkType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.DeeplinkList.DeeplinkType? = nil) {
            self.deeplink = deeplink
            self.deeplinkType = deeplinkType
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InteractiveAddOnList: Hashable, Sendable, JSON.Coded {
        public var cardId: String

        public init(cardId: String) {
            self.cardId = cardId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LandingPageUrlList: Hashable, Sendable, JSON.Coded {
        public var landingPageUrl: String?

        public init(landingPageUrl: String? = nil) {
            self.landingPageUrl = landingPageUrl
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create {
    public enum OperationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enable
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageList: Hashable, Sendable, JSON.Coded {
        public var pageId: String

        public init(pageId: String) {
            self.pageId = pageId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var adConfiguration: JSON?
        public var adName: JSON?
        public var adTextList: JSON?
        public var adgroupId: JSON?
        public var adgroupName: JSON?
        public var advertiserId: JSON?
        public var autoMessageList: JSON?
        public var callToActionList: JSON?
        public var campaignId: JSON?
        public var campaignName: JSON?
        public var createTime: JSON?
        public var creativeList: JSON?
        public var deeplinkList: JSON?
        public var interactiveAddOnList: JSON?
        public var landingPageUrlList: JSON?
        public var modifyTime: JSON?
        public var operationStatus: JSON?
        public var pageList: JSON?
        public var secondaryStatus: JSON?
        public var smartPlusAdId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            adConfiguration: JSON? = nil,
            adName: JSON? = nil,
            adTextList: JSON? = nil,
            adgroupId: JSON? = nil,
            adgroupName: JSON? = nil,
            advertiserId: JSON? = nil,
            autoMessageList: JSON? = nil,
            callToActionList: JSON? = nil,
            campaignId: JSON? = nil,
            campaignName: JSON? = nil,
            createTime: JSON? = nil,
            creativeList: JSON? = nil,
            deeplinkList: JSON? = nil,
            interactiveAddOnList: JSON? = nil,
            landingPageUrlList: JSON? = nil,
            modifyTime: JSON? = nil,
            operationStatus: JSON? = nil,
            pageList: JSON? = nil,
            secondaryStatus: JSON? = nil,
            smartPlusAdId: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.adConfiguration = adConfiguration
            self.adName = adName
            self.adTextList = adTextList
            self.adgroupId = adgroupId
            self.adgroupName = adgroupName
            self.advertiserId = advertiserId
            self.autoMessageList = autoMessageList
            self.callToActionList = callToActionList
            self.campaignId = campaignId
            self.campaignName = campaignName
            self.createTime = createTime
            self.creativeList = creativeList
            self.deeplinkList = deeplinkList
            self.interactiveAddOnList = interactiveAddOnList
            self.landingPageUrlList = landingPageUrlList
            self.modifyTime = modifyTime
            self.operationStatus = operationStatus
            self.pageList = pageList
            self.secondaryStatus = secondaryStatus
            self.smartPlusAdId = smartPlusAdId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.ObjectiveType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_PROMOTION": .appPromotion
            case "LEAD_GENERATION": .leadGeneration
            case "WEB_CONVERSIONS": .webConversions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appPromotion: "APP_PROMOTION"
        case .leadGeneration: "LEAD_GENERATION"
        case .webConversions: "WEB_CONVERSIONS"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.OptimizationGoal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANCHOR_CLICK_PURCHASE": .anchorClickPurchase
            case "CLICK": .click
            case "CONVERSATION": .conversation
            case "CONVERSION_LEADS": .conversionLeads
            case "CONVERT": .convert
            case "DESTINATION_VISIT": .destinationVisit
            case "ENGAGED_VIEW": .engagedView
            case "ENGAGED_VIEW_FIFTEEN": .engagedViewFifteen
            case "FOLLOWERS": .followers
            case "GMV": .gmv
            case "INITIATE_CHECKOUTS": .initiateCheckouts
            case "INSTALL": .install
            case "IN_APP_EVENT": .inAppEvent
            case "LEAD_GENERATION": .leadGeneration
            case "MESSAGE": .message
            case "MT_LIVE_ROOM": .mtLiveRoom
            case "MT_LIVE_SHOPPING": .mtLiveShopping
            case "PAGE_VISIT": .pageVisit
            case "POST_ENGAGEMENT": .postEngagement
            case "PRODUCT_CLICK_IN_LIVE": .productClickInLive
            case "PROFILE_VIEWS": .profileViews
            case "PURCHASES": .purchases
            case "REACH": .reach
            case "SHOW": .show
            case "TRAFFIC_LANDING_PAGE_VIEW": .trafficLandingPageView
            case "VALUE": .value
            case "VIDEO_VIEW": .videoView
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anchorClickPurchase: "ANCHOR_CLICK_PURCHASE"
        case .click: "CLICK"
        case .conversation: "CONVERSATION"
        case .conversionLeads: "CONVERSION_LEADS"
        case .convert: "CONVERT"
        case .destinationVisit: "DESTINATION_VISIT"
        case .engagedView: "ENGAGED_VIEW"
        case .engagedViewFifteen: "ENGAGED_VIEW_FIFTEEN"
        case .followers: "FOLLOWERS"
        case .gmv: "GMV"
        case .initiateCheckouts: "INITIATE_CHECKOUTS"
        case .install: "INSTALL"
        case .inAppEvent: "IN_APP_EVENT"
        case .leadGeneration: "LEAD_GENERATION"
        case .message: "MESSAGE"
        case .mtLiveRoom: "MT_LIVE_ROOM"
        case .mtLiveShopping: "MT_LIVE_SHOPPING"
        case .pageVisit: "PAGE_VISIT"
        case .postEngagement: "POST_ENGAGEMENT"
        case .productClickInLive: "PRODUCT_CLICK_IN_LIVE"
        case .profileViews: "PROFILE_VIEWS"
        case .purchases: "PURCHASES"
        case .reach: "REACH"
        case .show: "SHOW"
        case .trafficLandingPageView: "TRAFFIC_LANDING_PAGE_VIEW"
        case .value: "VALUE"
        case .videoView: "VIDEO_VIEW"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.PrimaryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATUS_ALL": .statusAll
            case "STATUS_CLOSED": .statusClosed
            case "STATUS_DELETE": .statusDelete
            case "STATUS_DELIVERY_OK": .statusDeliveryOk
            case "STATUS_DISABLE": .statusDisable
            case "STATUS_FROZEN": .statusFrozen
            case "STATUS_NOT_DELETE": .statusNotDelete
            case "STATUS_NOT_DELIVERY": .statusNotDelivery
            case "STATUS_RF_CLOSED": .statusRfClosed
            case "STATUS_TIME_DONE": .statusTimeDone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .statusAll: "STATUS_ALL"
        case .statusClosed: "STATUS_CLOSED"
        case .statusDelete: "STATUS_DELETE"
        case .statusDeliveryOk: "STATUS_DELIVERY_OK"
        case .statusDisable: "STATUS_DISABLE"
        case .statusFrozen: "STATUS_FROZEN"
        case .statusNotDelete: "STATUS_NOT_DELETE"
        case .statusNotDelivery: "STATUS_NOT_DELIVERY"
        case .statusRfClosed: "STATUS_RF_CLOSED"
        case .statusTimeDone: "STATUS_TIME_DONE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.SecondaryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADGROUP_STATUS_FROZEN": .adgroupStatusFrozen
            case "ADVERTISER_ACCOUNT_PUNISH": .advertiserAccountPunish
            case "ADVERTISER_CONTRACT_PENDING": .advertiserContractPending
            case "AD_STATUS_ADGROUP_ASSET_AUTHORIZATION_LOST": .adStatusAdgroupAssetAuthorizationLost
            case "AD_STATUS_ADGROUP_AUDIT_DENY": .adStatusAdgroupAuditDeny
            case "AD_STATUS_ADGROUP_DELETE": .adStatusAdgroupDelete
            case "AD_STATUS_ADGROUP_DISABLE": .adStatusAdgroupDisable
            case "AD_STATUS_ADGROUP_INDUSTRY_QUALIFICATION_DENY": .adStatusAdgroupIndustryQualificationDeny
            case "AD_STATUS_ADGROUP_INDUSTRY_QUALIFICATION_EXPIRED": .adStatusAdgroupIndustryQualificationExpired
            case "AD_STATUS_ADGROUP_INDUSTRY_QUALIFICATION_MISSING": .adStatusAdgroupIndustryQualificationMissing
            case "AD_STATUS_ADGROUP_PARTIAL_AUDIT_NO_DELIVERY": .adStatusAdgroupPartialAuditNoDelivery
            case "AD_STATUS_ADVERTISER_AUDIT": .adStatusAdvertiserAudit
            case "AD_STATUS_ADVERTISER_AUDIT_DENY": .adStatusAdvertiserAuditDeny
            case "AD_STATUS_ALL": .adStatusAll
            case "AD_STATUS_ANCHOR_UNAVAILABLE": .adStatusAnchorUnavailable
            case "AD_STATUS_ASSET_AUTHORIZATION_LOST": .adStatusAssetAuthorizationLost
            case "AD_STATUS_AUDIT": .adStatusAudit
            case "AD_STATUS_AUDIT_DENY": .adStatusAuditDeny
            case "AD_STATUS_BAD": .adStatusBad
            case "AD_STATUS_BALANCE_EXCEED": .adStatusBalanceExceed
            case "AD_STATUS_BUDGET_EXCEED": .adStatusBudgetExceed
            case "AD_STATUS_CAMPAIGN_DELETE": .adStatusCampaignDelete
            case "AD_STATUS_CAMPAIGN_DISABLE": .adStatusCampaignDisable
            case "AD_STATUS_CAMPAIGN_EXCEED": .adStatusCampaignExceed
            case "AD_STATUS_COLLECTION_TOGGLED_OFF": .adStatusCollectionToggledOff
            case "AD_STATUS_DELETE": .adStatusDelete
            case "AD_STATUS_DELIVERY_AND_REAUDIT": .adStatusDeliveryAndReaudit
            case "AD_STATUS_DELIVERY_AND_TRANSCODING_FAIL": .adStatusDeliveryAndTranscodingFail
            case "AD_STATUS_DELIVERY_OK": .adStatusDeliveryOk
            case "AD_STATUS_DISABLE": .adStatusDisable
            case "AD_STATUS_DONE": .adStatusDone
            case "AD_STATUS_EXPLORING": .adStatusExploring
            case "AD_STATUS_GOOD": .adStatusGood
            case "AD_STATUS_LIVE_OFFLINE": .adStatusLiveOffline
            case "AD_STATUS_MUSIC_AUTHORIZATION_MISSING": .adStatusMusicAuthorizationMissing
            case "AD_STATUS_NOT_DELETE": .adStatusNotDelete
            case "AD_STATUS_NOT_START": .adStatusNotStart
            case "AD_STATUS_OK": .adStatusOk
            case "AD_STATUS_PARTIAL_AUDIT_DELIVERY_OK": .adStatusPartialAuditDeliveryOk
            case "AD_STATUS_PIXEL_UNBIND": .adStatusPixelUnbind
            case "AD_STATUS_PRIVACY_POLICY_AUDIT": .adStatusPrivacyPolicyAudit
            case "AD_STATUS_PRIVACY_POLICY_REJECTED": .adStatusPrivacyPolicyRejected
            case "AD_STATUS_PROCESS_AUDIO": .adStatusProcessAudio
            case "AD_STATUS_PRODUCT_UNAVAILABLE": .adStatusProductUnavailable
            case "AD_STATUS_PROMOTE_ADGROUP_CLOSED": .adStatusPromoteAdgroupClosed
            case "AD_STATUS_PROMOTE_AD_OFFLINE_AUDIT": .adStatusPromoteAdOfflineAudit
            case "AD_STATUS_REAUDIT": .adStatusReaudit
            case "AD_STATUS_REVIEW_PARTIALLY_APPROVED": .adStatusReviewPartiallyApproved
            case "AD_STATUS_SHOWCASE_AUTHORIZATION_LOST": .adStatusShowcaseAuthorizationLost
            case "AD_STATUS_UNEXPLORED": .adStatusUnexplored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adgroupStatusFrozen: "ADGROUP_STATUS_FROZEN"
        case .advertiserAccountPunish: "ADVERTISER_ACCOUNT_PUNISH"
        case .advertiserContractPending: "ADVERTISER_CONTRACT_PENDING"
        case .adStatusAdgroupAssetAuthorizationLost: "AD_STATUS_ADGROUP_ASSET_AUTHORIZATION_LOST"
        case .adStatusAdgroupAuditDeny: "AD_STATUS_ADGROUP_AUDIT_DENY"
        case .adStatusAdgroupDelete: "AD_STATUS_ADGROUP_DELETE"
        case .adStatusAdgroupDisable: "AD_STATUS_ADGROUP_DISABLE"
        case .adStatusAdgroupIndustryQualificationDeny: "AD_STATUS_ADGROUP_INDUSTRY_QUALIFICATION_DENY"
        case .adStatusAdgroupIndustryQualificationExpired: "AD_STATUS_ADGROUP_INDUSTRY_QUALIFICATION_EXPIRED"
        case .adStatusAdgroupIndustryQualificationMissing: "AD_STATUS_ADGROUP_INDUSTRY_QUALIFICATION_MISSING"
        case .adStatusAdgroupPartialAuditNoDelivery: "AD_STATUS_ADGROUP_PARTIAL_AUDIT_NO_DELIVERY"
        case .adStatusAdvertiserAudit: "AD_STATUS_ADVERTISER_AUDIT"
        case .adStatusAdvertiserAuditDeny: "AD_STATUS_ADVERTISER_AUDIT_DENY"
        case .adStatusAll: "AD_STATUS_ALL"
        case .adStatusAnchorUnavailable: "AD_STATUS_ANCHOR_UNAVAILABLE"
        case .adStatusAssetAuthorizationLost: "AD_STATUS_ASSET_AUTHORIZATION_LOST"
        case .adStatusAudit: "AD_STATUS_AUDIT"
        case .adStatusAuditDeny: "AD_STATUS_AUDIT_DENY"
        case .adStatusBad: "AD_STATUS_BAD"
        case .adStatusBalanceExceed: "AD_STATUS_BALANCE_EXCEED"
        case .adStatusBudgetExceed: "AD_STATUS_BUDGET_EXCEED"
        case .adStatusCampaignDelete: "AD_STATUS_CAMPAIGN_DELETE"
        case .adStatusCampaignDisable: "AD_STATUS_CAMPAIGN_DISABLE"
        case .adStatusCampaignExceed: "AD_STATUS_CAMPAIGN_EXCEED"
        case .adStatusCollectionToggledOff: "AD_STATUS_COLLECTION_TOGGLED_OFF"
        case .adStatusDelete: "AD_STATUS_DELETE"
        case .adStatusDeliveryAndReaudit: "AD_STATUS_DELIVERY_AND_REAUDIT"
        case .adStatusDeliveryAndTranscodingFail: "AD_STATUS_DELIVERY_AND_TRANSCODING_FAIL"
        case .adStatusDeliveryOk: "AD_STATUS_DELIVERY_OK"
        case .adStatusDisable: "AD_STATUS_DISABLE"
        case .adStatusDone: "AD_STATUS_DONE"
        case .adStatusExploring: "AD_STATUS_EXPLORING"
        case .adStatusGood: "AD_STATUS_GOOD"
        case .adStatusLiveOffline: "AD_STATUS_LIVE_OFFLINE"
        case .adStatusMusicAuthorizationMissing: "AD_STATUS_MUSIC_AUTHORIZATION_MISSING"
        case .adStatusNotDelete: "AD_STATUS_NOT_DELETE"
        case .adStatusNotStart: "AD_STATUS_NOT_START"
        case .adStatusOk: "AD_STATUS_OK"
        case .adStatusPartialAuditDeliveryOk: "AD_STATUS_PARTIAL_AUDIT_DELIVERY_OK"
        case .adStatusPixelUnbind: "AD_STATUS_PIXEL_UNBIND"
        case .adStatusPrivacyPolicyAudit: "AD_STATUS_PRIVACY_POLICY_AUDIT"
        case .adStatusPrivacyPolicyRejected: "AD_STATUS_PRIVACY_POLICY_REJECTED"
        case .adStatusProcessAudio: "AD_STATUS_PROCESS_AUDIO"
        case .adStatusProductUnavailable: "AD_STATUS_PRODUCT_UNAVAILABLE"
        case .adStatusPromoteAdgroupClosed: "AD_STATUS_PROMOTE_ADGROUP_CLOSED"
        case .adStatusPromoteAdOfflineAudit: "AD_STATUS_PROMOTE_AD_OFFLINE_AUDIT"
        case .adStatusReaudit: "AD_STATUS_REAUDIT"
        case .adStatusReviewPartiallyApproved: "AD_STATUS_REVIEW_PARTIALLY_APPROVED"
        case .adStatusShowcaseAuthorizationLost: "AD_STATUS_SHOWCASE_AUTHORIZATION_LOST"
        case .adStatusUnexplored: "AD_STATUS_UNEXPLORED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering {
    public enum ObjectiveType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appPromotion
        case leadGeneration
        case webConversions
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering {
    public enum OptimizationGoal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anchorClickPurchase
        case click
        case conversation
        case conversionLeads
        case convert
        case destinationVisit
        case engagedView
        case engagedViewFifteen
        case followers
        case gmv
        case initiateCheckouts
        case install
        case inAppEvent
        case leadGeneration
        case message
        case mtLiveRoom
        case mtLiveShopping
        case pageVisit
        case postEngagement
        case productClickInLive
        case profileViews
        case purchases
        case reach
        case show
        case trafficLandingPageView
        case value
        case videoView
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering {
    public enum PrimaryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case statusAll
        case statusClosed
        case statusDelete
        case statusDeliveryOk
        case statusDisable
        case statusFrozen
        case statusNotDelete
        case statusNotDelivery
        case statusRfClosed
        case statusTimeDone
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering {
    public enum SecondaryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adgroupStatusFrozen
        case advertiserAccountPunish
        case advertiserContractPending
        case adStatusAdgroupAssetAuthorizationLost
        case adStatusAdgroupAuditDeny
        case adStatusAdgroupDelete
        case adStatusAdgroupDisable
        case adStatusAdgroupIndustryQualificationDeny
        case adStatusAdgroupIndustryQualificationExpired
        case adStatusAdgroupIndustryQualificationMissing
        case adStatusAdgroupPartialAuditNoDelivery
        case adStatusAdvertiserAudit
        case adStatusAdvertiserAuditDeny
        case adStatusAll
        case adStatusAnchorUnavailable
        case adStatusAssetAuthorizationLost
        case adStatusAudit
        case adStatusAuditDeny
        case adStatusBad
        case adStatusBalanceExceed
        case adStatusBudgetExceed
        case adStatusCampaignDelete
        case adStatusCampaignDisable
        case adStatusCampaignExceed
        case adStatusCollectionToggledOff
        case adStatusDelete
        case adStatusDeliveryAndReaudit
        case adStatusDeliveryAndTranscodingFail
        case adStatusDeliveryOk
        case adStatusDisable
        case adStatusDone
        case adStatusExploring
        case adStatusGood
        case adStatusLiveOffline
        case adStatusMusicAuthorizationMissing
        case adStatusNotDelete
        case adStatusNotStart
        case adStatusOk
        case adStatusPartialAuditDeliveryOk
        case adStatusPixelUnbind
        case adStatusPrivacyPolicyAudit
        case adStatusPrivacyPolicyRejected
        case adStatusProcessAudio
        case adStatusProductUnavailable
        case adStatusPromoteAdgroupClosed
        case adStatusPromoteAdOfflineAudit
        case adStatusReaudit
        case adStatusReviewPartiallyApproved
        case adStatusShowcaseAuthorizationLost
        case adStatusUnexplored
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var adgroupIds: [String]?
        public var campaignIds: [String]?
        public var creationFilterEndTime: String?
        public var creationFilterStartTime: String?
        public var modifiedAfter: String?
        public var objectiveType: TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.ObjectiveType?
        public var optimizationGoal: TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.OptimizationGoal?
        public var primaryStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.PrimaryStatus?
        public var secondaryStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.SecondaryStatus?
        public var smartPlusAdIds: [String]?

        public init(
            adgroupIds: [String]? = nil,
            campaignIds: [String]? = nil,
            creationFilterEndTime: String? = nil,
            creationFilterStartTime: String? = nil,
            modifiedAfter: String? = nil,
            objectiveType: TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.ObjectiveType? = nil,
            optimizationGoal: TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.OptimizationGoal? = nil,
            primaryStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.PrimaryStatus? = nil,
            secondaryStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering.SecondaryStatus? = nil,
            smartPlusAdIds: [String]? = nil
        ) {
            self.adgroupIds = adgroupIds
            self.campaignIds = campaignIds
            self.creationFilterEndTime = creationFilterEndTime
            self.creationFilterStartTime = creationFilterStartTime
            self.modifiedAfter = modifiedAfter
            self.objectiveType = objectiveType
            self.optimizationGoal = optimizationGoal
            self.primaryStatus = primaryStatus
            self.secondaryStatus = secondaryStatus
            self.smartPlusAdIds = smartPlusAdIds
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Reply.Get {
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

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtraInfoSetting: Hashable, Sendable, JSON.Coded {
        public var includeRejectInfo: Bool?
        public var includeViolationFrame: Bool?

        public init(includeRejectInfo: Bool? = nil, includeViolationFrame: Bool? = nil) {
            self.includeRejectInfo = includeRejectInfo
            self.includeViolationFrame = includeViolationFrame
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextInfo: Hashable, Sendable, JSON.Coded {
        public var appId: Int64?
        public var coreUserId: Int64?
        public var developerId: Int64?
        public var developerRegion: String?
        public var referer: String?
        public var userAgent: String?
        public var xForwardedFor: String?
        public var xRealIp: String?

        public init(
            appId: Int64? = nil,
            coreUserId: Int64? = nil,
            developerId: Int64? = nil,
            developerRegion: String? = nil,
            referer: String? = nil,
            userAgent: String? = nil,
            xForwardedFor: String? = nil,
            xRealIp: String? = nil
        ) {
            self.appId = appId
            self.coreUserId = coreUserId
            self.developerId = developerId
            self.developerRegion = developerRegion
            self.referer = referer
            self.userAgent = userAgent
            self.xForwardedFor = xForwardedFor
            self.xRealIp = xRealIp
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Reply.ReviewInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var materialReviewInfos: JSON?
        public var smartPlusAdReviewInfos: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(materialReviewInfos: JSON? = nil, smartPlusAdReviewInfos: JSON? = nil, additional: [String: JSON] = [:]) {
            self.materialReviewInfos = materialReviewInfos
            self.smartPlusAdReviewInfos = smartPlusAdReviewInfos
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.AutoDisclaimerTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISCOUNT": .discount
            case "EMISSION": .emission
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discount: "DISCOUNT"
        case .emission: "EMISSION"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.DarkPostStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OFF": .off
            case "ON": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "OFF"
        case .on: "ON"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.EndCardCta {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOK_NOW": .bookNow
            case "CONTACT_US": .contactUs
            case "LEARN_MORE": .learnMore
            case "ORDER_NOW": .orderNow
            case "READ_MORE": .readMore
            case "SEARCH_INVENTORY": .searchInventory
            case "SHOP_NOW": .shopNow
            case "SIGN_UP": .signUp
            case "VIEW_MORE": .viewMore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bookNow: "BOOK_NOW"
        case .contactUs: "CONTACT_US"
        case .learnMore: "LEARN_MORE"
        case .orderNow: "ORDER_NOW"
        case .readMore: "READ_MORE"
        case .searchInventory: "SEARCH_INVENTORY"
        case .shopNow: "SHOP_NOW"
        case .signUp: "SIGN_UP"
        case .viewMore: "VIEW_MORE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.FallbackType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_INSTALL": .appInstall
            case "UNSET": .unset
            case "WEBSITE": .website
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appInstall: "APP_INSTALL"
        case .unset: "UNSET"
        case .website: "WEBSITE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.ProductSpecificType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "CUSTOMIZED_PRODUCTS": .customizedProducts
            case "PRODUCT_SET": .productSet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .customizedProducts: "CUSTOMIZED_PRODUCTS"
        case .productSet: "PRODUCT_SET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration {
    public enum AutoDisclaimerTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discount
        case emission
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration {
    public enum DarkPostStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration {
    public enum EndCardCta: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bookNow
        case contactUs
        case learnMore
        case orderNow
        case readMore
        case searchInventory
        case shopNow
        case signUp
        case viewMore
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration {
    public enum FallbackType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appInstall
        case unset
        case website
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneInfo: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String?
        public var phoneRegionCallingCode: String?
        public var phoneRegionCode: String?

        public init(phoneNumber: String? = nil, phoneRegionCallingCode: String? = nil, phoneRegionCode: String? = nil) {
            self.phoneNumber = phoneNumber
            self.phoneRegionCallingCode = phoneRegionCallingCode
            self.phoneRegionCode = phoneRegionCode
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration {
    public enum ProductSpecificType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case customizedProducts
        case productSet
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingInfo: Hashable, Sendable, JSON.Coded {
        public var clickTrackingUrl: String?
        public var impressionTrackingUrl: String?
        public var trackingAppId: String?

        public init(clickTrackingUrl: String? = nil, impressionTrackingUrl: String? = nil, trackingAppId: String? = nil) {
            self.clickTrackingUrl = clickTrackingUrl
            self.impressionTrackingUrl = impressionTrackingUrl
            self.trackingAppId = trackingAppId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UtmParams: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CallToActionList.CallToAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPLY_NOW": .applyNow
            case "BOOK_NOW": .bookNow
            case "CALL_NOW": .callNow
            case "CHECK_AVAILABILITY": .checkAvailability
            case "CONTACT_US": .contactUs
            case "DOWNLOAD_NOW": .downloadNow
            case "EXPERIENCE_NOW": .experienceNow
            case "GET_QUOTE": .getQuote
            case "GET_SHOWTIMES": .getShowtimes
            case "GET_TICKETS_NOW": .getTicketsNow
            case "INSTALL_NOW": .installNow
            case "INTERESTED": .interested
            case "JOIN_THIS_HASHTAG": .joinThisHashtag
            case "LEARN_MORE": .learnMore
            case "LISTEN_NOW": .listenNow
            case "ORDER_NOW": .orderNow
            case "PLAY_GAME": .playGame
            case "PREORDER_NOW": .preorderNow
            case "READ_MORE": .readMore
            case "SEND_MESSAGE": .sendMessage
            case "SHOOT_WITH_THIS_EFFECT": .shootWithThisEffect
            case "SHOP_NOW": .shopNow
            case "SIGN_UP": .signUp
            case "SUBSCRIBE": .subscribe
            case "VIEW_NOW": .viewNow
            case "VIEW_PROFILE": .viewProfile
            case "VIEW_VIDEO_WITH_THIS_EFFECT": .viewVideoWithThisEffect
            case "VISIT_STORE": .visitStore
            case "WATCH_LIVE": .watchLive
            case "WATCH_NOW": .watchNow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applyNow: "APPLY_NOW"
        case .bookNow: "BOOK_NOW"
        case .callNow: "CALL_NOW"
        case .checkAvailability: "CHECK_AVAILABILITY"
        case .contactUs: "CONTACT_US"
        case .downloadNow: "DOWNLOAD_NOW"
        case .experienceNow: "EXPERIENCE_NOW"
        case .getQuote: "GET_QUOTE"
        case .getShowtimes: "GET_SHOWTIMES"
        case .getTicketsNow: "GET_TICKETS_NOW"
        case .installNow: "INSTALL_NOW"
        case .interested: "INTERESTED"
        case .joinThisHashtag: "JOIN_THIS_HASHTAG"
        case .learnMore: "LEARN_MORE"
        case .listenNow: "LISTEN_NOW"
        case .orderNow: "ORDER_NOW"
        case .playGame: "PLAY_GAME"
        case .preorderNow: "PREORDER_NOW"
        case .readMore: "READ_MORE"
        case .sendMessage: "SEND_MESSAGE"
        case .shootWithThisEffect: "SHOOT_WITH_THIS_EFFECT"
        case .shopNow: "SHOP_NOW"
        case .signUp: "SIGN_UP"
        case .subscribe: "SUBSCRIBE"
        case .viewNow: "VIEW_NOW"
        case .viewProfile: "VIEW_PROFILE"
        case .viewVideoWithThisEffect: "VIEW_VIDEO_WITH_THIS_EFFECT"
        case .visitStore: "VISIT_STORE"
        case .watchLive: "WATCH_LIVE"
        case .watchNow: "WATCH_NOW"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CallToActionList {
    public enum CallToAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applyNow
        case bookNow
        case callNow
        case checkAvailability
        case contactUs
        case downloadNow
        case experienceNow
        case getQuote
        case getShowtimes
        case getTicketsNow
        case installNow
        case interested
        case joinThisHashtag
        case learnMore
        case listenNow
        case orderNow
        case playGame
        case preorderNow
        case readMore
        case sendMessage
        case shootWithThisEffect
        case shopNow
        case signUp
        case subscribe
        case viewNow
        case viewProfile
        case viewVideoWithThisEffect
        case visitStore
        case watchLive
        case watchNow
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.AdFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAROUSEL_ADS": .carouselAds
            case "CATALOG_CAROUSEL": .catalogCarousel
            case "SINGLE_VIDEO": .singleVideo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .carouselAds: "CAROUSEL_ADS"
        case .catalogCarousel: "CATALOG_CAROUSEL"
        case .singleVideo: "SINGLE_VIDEO"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.AigcDisclosureType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_DECLARED": .notDeclared
            case "SELF_DISCLOSURE": .selfDisclosure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notDeclared: "NOT_DECLARED"
        case .selfDisclosure: "SELF_DISCLOSURE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "BC_AUTH_TT": .bcAuthTt
            case "CUSTOMIZED_USER": .customizedUser
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .bcAuthTt: "BC_AUTH_TT"
        case .customizedUser: "CUSTOMIZED_USER"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo {
    public enum AdFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carouselAds
        case catalogCarousel
        case singleVideo
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo {
    public enum AigcDisclosureType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notDeclared
        case selfDisclosure
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case bcAuthTt
        case customizedUser
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageInfo: Hashable, Sendable, JSON.Coded {
        public var webUri: String

        public init(webUri: String) {
            self.webUri = webUri
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MusicInfo: Hashable, Sendable, JSON.Coded {
        public var musicId: String

        public init(musicId: String) {
            self.musicId = musicId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoInfo: Hashable, Sendable, JSON.Coded {
        public var videoId: String
        public var fileName: String?

        public init(videoId: String, fileName: String? = nil) {
            self.videoId = videoId
            self.fileName = fileName
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreativeInfo: Hashable, Sendable, JSON.Coded {
        public var adFormat: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.AdFormat
        public var aigcDisclosureType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.AigcDisclosureType?
        public var identityAuthorizedBcId: String?
        public var identityId: String?
        public var identityType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.IdentityType?
        public var imageInfo: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.ImageInfo]?
        public var musicInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.MusicInfo?
        public var tiktokItemId: String?
        public var videoInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.VideoInfo?

        public init(
            adFormat: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.AdFormat,
            aigcDisclosureType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.AigcDisclosureType? = nil,
            identityAuthorizedBcId: String? = nil,
            identityId: String? = nil,
            identityType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.IdentityType? = nil,
            imageInfo: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.ImageInfo]? = nil,
            musicInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.MusicInfo? = nil,
            tiktokItemId: String? = nil,
            videoInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo.VideoInfo? = nil
        ) {
            self.adFormat = adFormat
            self.aigcDisclosureType = aigcDisclosureType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityId = identityId
            self.identityType = identityType
            self.imageInfo = imageInfo
            self.musicInfo = musicInfo
            self.tiktokItemId = tiktokItemId
            self.videoInfo = videoInfo
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.DeeplinkList.DeeplinkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFERRED_DEEPLINK": .deferredDeeplink
            case "NORMAL": .normal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deferredDeeplink: "DEFERRED_DEEPLINK"
        case .normal: "NORMAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.DeeplinkList {
    public enum DeeplinkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deferredDeeplink
        case normal
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdConfiguration: Hashable, Sendable, JSON.Coded {
        public var autoDisclaimerTypes: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.AutoDisclaimerTypes]?
        public var callToActionId: String?
        public var catalogCreativeToggle: Bool?
        public var darkPostStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.DarkPostStatus?
        public var endCardCta: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.EndCardCta?
        public var fallbackType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.FallbackType?
        public var identityId: String?
        public var identityType: String?
        public var phoneInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.PhoneInfo?
        public var productIds: [String]?
        public var productSetId: String?
        public var productSpecificType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.ProductSpecificType?
        public var trackingInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.TrackingInfo?
        public var utmParams: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.UtmParams]?

        public init(
            autoDisclaimerTypes: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.AutoDisclaimerTypes]? = nil,
            callToActionId: String? = nil,
            catalogCreativeToggle: Bool? = nil,
            darkPostStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.DarkPostStatus? = nil,
            endCardCta: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.EndCardCta? = nil,
            fallbackType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.FallbackType? = nil,
            identityId: String? = nil,
            identityType: String? = nil,
            phoneInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.PhoneInfo? = nil,
            productIds: [String]? = nil,
            productSetId: String? = nil,
            productSpecificType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.ProductSpecificType? = nil,
            trackingInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.TrackingInfo? = nil,
            utmParams: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration.UtmParams]? = nil
        ) {
            self.autoDisclaimerTypes = autoDisclaimerTypes
            self.callToActionId = callToActionId
            self.catalogCreativeToggle = catalogCreativeToggle
            self.darkPostStatus = darkPostStatus
            self.endCardCta = endCardCta
            self.fallbackType = fallbackType
            self.identityId = identityId
            self.identityType = identityType
            self.phoneInfo = phoneInfo
            self.productIds = productIds
            self.productSetId = productSetId
            self.productSpecificType = productSpecificType
            self.trackingInfo = trackingInfo
            self.utmParams = utmParams
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdTextList: Hashable, Sendable, JSON.Coded {
        public var adText: String

        public init(adText: String) {
            self.adText = adText
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallToActionList: Hashable, Sendable, JSON.Coded {
        public var callToAction: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CallToActionList.CallToAction

        public init(callToAction: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CallToActionList.CallToAction) {
            self.callToAction = callToAction
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreativeList: Hashable, Sendable, JSON.Coded {
        public var creativeInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo

        public init(creativeInfo: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList.CreativeInfo) {
            self.creativeInfo = creativeInfo
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeeplinkList: Hashable, Sendable, JSON.Coded {
        public var deeplink: String?
        public var deeplinkType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.DeeplinkList.DeeplinkType?

        public init(deeplink: String? = nil, deeplinkType: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.DeeplinkList.DeeplinkType? = nil) {
            self.deeplink = deeplink
            self.deeplinkType = deeplinkType
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InteractiveAddOnList: Hashable, Sendable, JSON.Coded {
        public var cardId: String

        public init(cardId: String) {
            self.cardId = cardId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LandingPageUrlList: Hashable, Sendable, JSON.Coded {
        public var landingPageUrl: String?

        public init(landingPageUrl: String? = nil) {
            self.landingPageUrl = landingPageUrl
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageList: Hashable, Sendable, JSON.Coded {
        public var pageId: String

        public init(pageId: String) {
            self.pageId = pageId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Ad.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var adConfiguration: JSON?
        public var adName: JSON?
        public var adTextList: JSON?
        public var adgroupId: JSON?
        public var adgroupName: JSON?
        public var advertiserId: JSON?
        public var autoMessageList: JSON?
        public var callToActionList: JSON?
        public var campaignId: JSON?
        public var campaignName: JSON?
        public var createTime: JSON?
        public var creativeList: JSON?
        public var deeplinkList: JSON?
        public var interactiveAddOnList: JSON?
        public var landingPageUrlList: JSON?
        public var modifyTime: JSON?
        public var operationStatus: JSON?
        public var pageList: JSON?
        public var secondaryStatus: JSON?
        public var smartPlusAdId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            adConfiguration: JSON? = nil,
            adName: JSON? = nil,
            adTextList: JSON? = nil,
            adgroupId: JSON? = nil,
            adgroupName: JSON? = nil,
            advertiserId: JSON? = nil,
            autoMessageList: JSON? = nil,
            callToActionList: JSON? = nil,
            campaignId: JSON? = nil,
            campaignName: JSON? = nil,
            createTime: JSON? = nil,
            creativeList: JSON? = nil,
            deeplinkList: JSON? = nil,
            interactiveAddOnList: JSON? = nil,
            landingPageUrlList: JSON? = nil,
            modifyTime: JSON? = nil,
            operationStatus: JSON? = nil,
            pageList: JSON? = nil,
            secondaryStatus: JSON? = nil,
            smartPlusAdId: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.adConfiguration = adConfiguration
            self.adName = adName
            self.adTextList = adTextList
            self.adgroupId = adgroupId
            self.adgroupName = adgroupName
            self.advertiserId = advertiserId
            self.autoMessageList = autoMessageList
            self.callToActionList = callToActionList
            self.campaignId = campaignId
            self.campaignName = campaignName
            self.createTime = createTime
            self.creativeList = creativeList
            self.deeplinkList = deeplinkList
            self.interactiveAddOnList = interactiveAddOnList
            self.landingPageUrlList = landingPageUrlList
            self.modifyTime = modifyTime
            self.operationStatus = operationStatus
            self.pageList = pageList
            self.secondaryStatus = secondaryStatus
            self.smartPlusAdId = smartPlusAdId
            self.additional = additional
        }
    }
}
