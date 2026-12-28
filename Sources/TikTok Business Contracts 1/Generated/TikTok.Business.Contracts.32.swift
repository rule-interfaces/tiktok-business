public import Coder
import Coder_Macros
public import Form
import Form_Decimal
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
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts1.Campaign {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GmvMax: GmvMax.Interface, Sendable {
        public protocol Interface {
            var session: TikTokBusinessContracts1.Campaign.GmvMax.Session { get }
            func create(_ request: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Reply.Create
            func info(_ query: TikTokBusinessContracts1.Campaign.GmvMax.Request.InfoQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Reply.Info
            func update(_ request: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax: HTTP.Interface {}

extension TikTokBusinessContracts1.Campaign.GmvMax.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/campaign/gmv_max/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.GmvMax.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.GmvMax.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/campaign/gmv_max/info"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Campaign.GmvMax.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.GmvMax.Reply.Info.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.GmvMax.Reply.Info.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/campaign/gmv_max/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.GmvMax.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.GmvMax.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax {
    public enum Request {}
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var campaignName: String
        public let deepBidType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.DeepBidType
        public let optimizationGoal: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.OptimizationGoal
        public var requestId: String
        public var scheduleStartTime: String
        public var scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ScheduleType
        public var shoppingAdsType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ShoppingAdsType
        public var storeAuthorizedBcId: String
        public var storeId: String
        public var affiliatePostsEnabled: Bool?
        public var autoBudgetEnabled: Bool?
        public var budget: JSON.Decimal?
        public var customAnchorVideoList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList]?
        public var identityList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.IdentityList]?
        public var itemGroupIds: [String]?
        public var itemList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList]?
        public var productSpecificType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ProductSpecificType?
        public var productVideoSpecificType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ProductVideoSpecificType?
        public var promotionDays: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays?
        public var roasBid: Double?
        public var scheduleEndTime: String?

        public init(
            advertiserId: String,
            campaignName: String,
            requestId: String,
            scheduleStartTime: String,
            scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ScheduleType,
            shoppingAdsType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ShoppingAdsType,
            storeAuthorizedBcId: String,
            storeId: String,
            affiliatePostsEnabled: Bool? = nil,
            autoBudgetEnabled: Bool? = nil,
            budget: JSON.Decimal? = nil,
            customAnchorVideoList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList]? = nil,
            identityList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.IdentityList]? = nil,
            itemGroupIds: [String]? = nil,
            itemList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList]? = nil,
            productSpecificType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ProductSpecificType? = nil,
            productVideoSpecificType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ProductVideoSpecificType? = nil,
            promotionDays: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays? = nil,
            roasBid: Double? = nil,
            scheduleEndTime: String? = nil
        ) {
            self.advertiserId = advertiserId
            self.campaignName = campaignName
            self.requestId = requestId
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.shoppingAdsType = shoppingAdsType
            self.storeAuthorizedBcId = storeAuthorizedBcId
            self.storeId = storeId
            self.affiliatePostsEnabled = affiliatePostsEnabled
            self.autoBudgetEnabled = autoBudgetEnabled
            self.budget = budget
            self.customAnchorVideoList = customAnchorVideoList
            self.identityList = identityList
            self.itemGroupIds = itemGroupIds
            self.itemList = itemList
            self.productSpecificType = productSpecificType
            self.productVideoSpecificType = productVideoSpecificType
            self.promotionDays = promotionDays
            self.roasBid = roasBid
            self.scheduleEndTime = scheduleEndTime
            self.deepBidType = .voMinRoas
            self.optimizationGoal = .value
        }

        private init(
            advertiserId: String,
            campaignName: String,
            deepBidType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.DeepBidType,
            optimizationGoal: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.OptimizationGoal,
            requestId: String,
            scheduleStartTime: String,
            scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ScheduleType,
            shoppingAdsType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ShoppingAdsType,
            storeAuthorizedBcId: String,
            storeId: String,
            affiliatePostsEnabled: Bool?,
            autoBudgetEnabled: Bool?,
            budget: JSON.Decimal?,
            customAnchorVideoList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList]?,
            identityList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.IdentityList]?,
            itemGroupIds: [String]?,
            itemList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList]?,
            productSpecificType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ProductSpecificType?,
            productVideoSpecificType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ProductVideoSpecificType?,
            promotionDays: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays?,
            roasBid: Double?,
            scheduleEndTime: String?
        ) {
            self.advertiserId = advertiserId
            self.campaignName = campaignName
            self.deepBidType = deepBidType
            self.optimizationGoal = optimizationGoal
            self.requestId = requestId
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.shoppingAdsType = shoppingAdsType
            self.storeAuthorizedBcId = storeAuthorizedBcId
            self.storeId = storeId
            self.affiliatePostsEnabled = affiliatePostsEnabled
            self.autoBudgetEnabled = autoBudgetEnabled
            self.budget = budget
            self.customAnchorVideoList = customAnchorVideoList
            self.identityList = identityList
            self.itemGroupIds = itemGroupIds
            self.itemList = itemList
            self.productSpecificType = productSpecificType
            self.productVideoSpecificType = productVideoSpecificType
            self.promotionDays = promotionDays
            self.roasBid = roasBid
            self.scheduleEndTime = scheduleEndTime
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var campaignId: String

        public init(advertiserId: String, campaignId: String) {
            self.advertiserId = advertiserId
            self.campaignId = campaignId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var campaignId: String
        public var affiliatePostsEnabled: Bool?
        public var autoBudgetEnabled: Bool?
        public var budget: JSON.Decimal?
        public var campaignName: String?
        public var customAnchorVideoList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.CustomAnchorVideoList]?
        public var itemGroupIds: [String]?
        public var itemList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList]?
        public var promotionDays: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays?
        public var roasBid: Double?
        public var scheduleEndTime: String?
        public var scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ScheduleType?

        public init(
            advertiserId: String,
            campaignId: String,
            affiliatePostsEnabled: Bool? = nil,
            autoBudgetEnabled: Bool? = nil,
            budget: JSON.Decimal? = nil,
            campaignName: String? = nil,
            customAnchorVideoList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.CustomAnchorVideoList]? = nil,
            itemGroupIds: [String]? = nil,
            itemList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList]? = nil,
            promotionDays: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays? = nil,
            roasBid: Double? = nil,
            scheduleEndTime: String? = nil,
            scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ScheduleType? = nil
        ) {
            self.advertiserId = advertiserId
            self.campaignId = campaignId
            self.affiliatePostsEnabled = affiliatePostsEnabled
            self.autoBudgetEnabled = autoBudgetEnabled
            self.budget = budget
            self.campaignName = campaignName
            self.customAnchorVideoList = customAnchorVideoList
            self.itemGroupIds = itemGroupIds
            self.itemList = itemList
            self.promotionDays = promotionDays
            self.roasBid = roasBid
            self.scheduleEndTime = scheduleEndTime
            self.scheduleType = scheduleType
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Campaign.GmvMax.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Campaign.GmvMax.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Campaign.GmvMax.Reply.Info.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Campaign.GmvMax.Reply.Info.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Campaign.GmvMax.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Campaign.GmvMax.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList.IdentityInfo.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "BC_AUTH_TT": .bcAuthTt
            case "TTS_TT": .ttsTt
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .bcAuthTt: "BC_AUTH_TT"
        case .ttsTt: "TTS_TT"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList.IdentityInfo {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case bcAuthTt
        case ttsTt
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityInfo: Hashable, Sendable, JSON.Coded {
        public var identityId: String
        public var identityType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList.IdentityInfo.IdentityType
        public var identityAuthorizedBcId: String?
        public var identityAuthorizedShopId: String?
        public var storeId: String?

        public init(
            identityId: String,
            identityType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList.IdentityInfo.IdentityType,
            identityAuthorizedBcId: String? = nil,
            identityAuthorizedShopId: String? = nil,
            storeId: String? = nil
        ) {
            self.identityId = identityId
            self.identityType = identityType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityAuthorizedShopId = identityAuthorizedShopId
            self.storeId = storeId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.DeepBidType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.IdentityList.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "BC_AUTH_TT": .bcAuthTt
            case "TTS_TT": .ttsTt
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .bcAuthTt: "BC_AUTH_TT"
        case .ttsTt: "TTS_TT"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.IdentityList {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case bcAuthTt
        case ttsTt
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList.IdentityInfo.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "BC_AUTH_TT": .bcAuthTt
            case "TTS_TT": .ttsTt
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .bcAuthTt: "BC_AUTH_TT"
        case .ttsTt: "TTS_TT"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList.IdentityInfo {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case bcAuthTt
        case ttsTt
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityInfo: Hashable, Sendable, JSON.Coded {
        public var identityId: String
        public var identityType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList.IdentityInfo.IdentityType
        public var identityAuthorizedBcId: String?
        public var identityAuthorizedShopId: String?
        public var storeId: String?

        public init(
            identityId: String,
            identityType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList.IdentityInfo.IdentityType,
            identityAuthorizedBcId: String? = nil,
            identityAuthorizedShopId: String? = nil,
            storeId: String? = nil
        ) {
            self.identityId = identityId
            self.identityType = identityType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityAuthorizedShopId = identityAuthorizedShopId
            self.storeId = storeId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoInfo: Hashable, Sendable, JSON.Coded {
        public var videoId: String

        public init(videoId: String) {
            self.videoId = videoId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.OptimizationGoal {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ProductSpecificType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "CUSTOMIZED_PRODUCTS": .customizedProducts
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .customizedProducts: "CUSTOMIZED_PRODUCTS"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ProductVideoSpecificType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO_SELECTION": .autoSelection
            case "CUSTOM_SELECTION": .customSelection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoSelection: "AUTO_SELECTION"
        case .customSelection: "CUSTOM_SELECTION"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays.CustomScheduleList.ScheduleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FROMTIME": .fromtime
            case "STARTEND": .startend
            case "DAYS": .days
            case "WEEKLY": .weekly
            case "STARTDURATION": .startduration
            case "FROMTIME_DAILY_DURATION": .fromtimeDailyDuration
            case "STARTEND_DAILY_DURATION": .startendDailyDuration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fromtime: "FROMTIME"
        case .startend: "STARTEND"
        case .days: "DAYS"
        case .weekly: "WEEKLY"
        case .startduration: "STARTDURATION"
        case .fromtimeDailyDuration: "FROMTIME_DAILY_DURATION"
        case .startendDailyDuration: "STARTEND_DAILY_DURATION"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays.CustomScheduleList {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fromtime
        case startend
        case days
        case weekly
        case startduration
        case fromtimeDailyDuration
        case startendDailyDuration
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomScheduleList: Hashable, Sendable, JSON.Coded {
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays.CustomScheduleList.ScheduleType?

        public init(
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays.CustomScheduleList.ScheduleType? = nil
        ) {
            self.endDate = endDate
            self.startDate = startDate
            self.scheduleType = scheduleType
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ScheduleType {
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

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ShoppingAdsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIVE": .live
            case "PRODUCT": .product
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "LIVE"
        case .product: "PRODUCT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAnchorVideoList: Hashable, Sendable, JSON.Coded {
        public var identityInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList.IdentityInfo?
        public var itemId: String?
        public var spuIdList: [String]?

        public init(identityInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList.IdentityInfo? = nil, itemId: String? = nil, spuIdList: [String]? = nil) {
            self.identityInfo = identityInfo
            self.itemId = itemId
            self.spuIdList = spuIdList
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create {
    public enum DeepBidType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voMinRoas = "VO_MIN_ROAS"
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityList: Hashable, Sendable, JSON.Coded {
        public var identityId: String
        public var identityType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.IdentityList.IdentityType
        public var identityAuthorizedBcId: String?
        public var identityAuthorizedShopId: String?
        public var storeId: String?

        public init(
            identityId: String,
            identityType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.IdentityList.IdentityType,
            identityAuthorizedBcId: String? = nil,
            identityAuthorizedShopId: String? = nil,
            storeId: String? = nil
        ) {
            self.identityId = identityId
            self.identityType = identityType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityAuthorizedShopId = identityAuthorizedShopId
            self.storeId = storeId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemList: Hashable, Sendable, JSON.Coded {
        public var identityInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList.IdentityInfo?
        public var itemId: String?
        public var spuIdList: [String]?
        public var videoInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList.VideoInfo?

        public init(
            identityInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList.IdentityInfo? = nil,
            itemId: String? = nil,
            spuIdList: [String]? = nil,
            videoInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList.VideoInfo? = nil
        ) {
            self.identityInfo = identityInfo
            self.itemId = itemId
            self.spuIdList = spuIdList
            self.videoInfo = videoInfo
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create {
    public enum OptimizationGoal: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case value = "VALUE"
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create {
    public enum ProductSpecificType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case customizedProducts
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create {
    public enum ProductVideoSpecificType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoSelection
        case customSelection
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionDays: Hashable, Sendable, JSON.Coded {
        public var autoScheduleEnabled: Bool?
        public var customScheduleList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays.CustomScheduleList]?
        public var isEnabled: Bool?
        public var roasBidMultiplier: Int32?

        public init(
            autoScheduleEnabled: Bool? = nil,
            customScheduleList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays.CustomScheduleList]? = nil,
            isEnabled: Bool? = nil,
            roasBidMultiplier: Int32? = nil
        ) {
            self.autoScheduleEnabled = autoScheduleEnabled
            self.customScheduleList = customScheduleList
            self.isEnabled = isEnabled
            self.roasBidMultiplier = roasBidMultiplier
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduleFromNow
        case scheduleStartEnd
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Create {
    public enum ShoppingAdsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case product
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advertiserId: JSON?
        public var affiliatePostsEnabled: JSON?
        public var ageGroups: JSON?
        public var autoBudgetEnabled: JSON?
        public var budget: JSON?
        public var campaignCustomAnchorVideoId: JSON?
        public var campaignId: JSON?
        public var campaignName: JSON?
        public var customAnchorVideoList: JSON?
        public var deepBidType: JSON?
        public var identityList: JSON?
        public var itemGroupIds: JSON?
        public var itemList: JSON?
        public var locationIds: JSON?
        public var operationStatus: JSON?
        public var optimizationGoal: JSON?
        public var placements: JSON?
        public var productSpecificType: JSON?
        public var productVideoSpecificType: JSON?
        public var promotionDays: JSON?
        public var roasBid: JSON?
        public var roiProtectionEnabled: JSON?
        public var scheduleEndTime: JSON?
        public var scheduleStartTime: JSON?
        public var scheduleType: JSON?
        public var shoppingAdsType: JSON?
        public var storeAuthorizedBcId: JSON?
        public var storeId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            advertiserId: JSON? = nil,
            affiliatePostsEnabled: JSON? = nil,
            ageGroups: JSON? = nil,
            autoBudgetEnabled: JSON? = nil,
            budget: JSON? = nil,
            campaignCustomAnchorVideoId: JSON? = nil,
            campaignId: JSON? = nil,
            campaignName: JSON? = nil,
            customAnchorVideoList: JSON? = nil,
            deepBidType: JSON? = nil,
            identityList: JSON? = nil,
            itemGroupIds: JSON? = nil,
            itemList: JSON? = nil,
            locationIds: JSON? = nil,
            operationStatus: JSON? = nil,
            optimizationGoal: JSON? = nil,
            placements: JSON? = nil,
            productSpecificType: JSON? = nil,
            productVideoSpecificType: JSON? = nil,
            promotionDays: JSON? = nil,
            roasBid: JSON? = nil,
            roiProtectionEnabled: JSON? = nil,
            scheduleEndTime: JSON? = nil,
            scheduleStartTime: JSON? = nil,
            scheduleType: JSON? = nil,
            shoppingAdsType: JSON? = nil,
            storeAuthorizedBcId: JSON? = nil,
            storeId: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.advertiserId = advertiserId
            self.affiliatePostsEnabled = affiliatePostsEnabled
            self.ageGroups = ageGroups
            self.autoBudgetEnabled = autoBudgetEnabled
            self.budget = budget
            self.campaignCustomAnchorVideoId = campaignCustomAnchorVideoId
            self.campaignId = campaignId
            self.campaignName = campaignName
            self.customAnchorVideoList = customAnchorVideoList
            self.deepBidType = deepBidType
            self.identityList = identityList
            self.itemGroupIds = itemGroupIds
            self.itemList = itemList
            self.locationIds = locationIds
            self.operationStatus = operationStatus
            self.optimizationGoal = optimizationGoal
            self.placements = placements
            self.productSpecificType = productSpecificType
            self.productVideoSpecificType = productVideoSpecificType
            self.promotionDays = promotionDays
            self.roasBid = roasBid
            self.roiProtectionEnabled = roiProtectionEnabled
            self.scheduleEndTime = scheduleEndTime
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.shoppingAdsType = shoppingAdsType
            self.storeAuthorizedBcId = storeAuthorizedBcId
            self.storeId = storeId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Reply.Info {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advertiserId: JSON?
        public var affiliatePostsEnabled: JSON?
        public var ageGroups: JSON?
        public var autoBudgetEnabled: JSON?
        public var budget: JSON?
        public var campaignCustomAnchorVideoId: JSON?
        public var campaignId: JSON?
        public var campaignName: JSON?
        public var customAnchorVideoList: JSON?
        public var deepBidType: JSON?
        public var identityList: JSON?
        public var itemGroupIds: JSON?
        public var itemList: JSON?
        public var locationIds: JSON?
        public var operationStatus: JSON?
        public var optimizationGoal: JSON?
        public var placements: JSON?
        public var productSpecificType: JSON?
        public var productVideoSpecificType: JSON?
        public var promotionDays: JSON?
        public var roasBid: JSON?
        public var roiProtectionEnabled: JSON?
        public var scheduleEndTime: JSON?
        public var scheduleStartTime: JSON?
        public var scheduleType: JSON?
        public var shoppingAdsType: JSON?
        public var storeAuthorizedBcId: JSON?
        public var storeId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            advertiserId: JSON? = nil,
            affiliatePostsEnabled: JSON? = nil,
            ageGroups: JSON? = nil,
            autoBudgetEnabled: JSON? = nil,
            budget: JSON? = nil,
            campaignCustomAnchorVideoId: JSON? = nil,
            campaignId: JSON? = nil,
            campaignName: JSON? = nil,
            customAnchorVideoList: JSON? = nil,
            deepBidType: JSON? = nil,
            identityList: JSON? = nil,
            itemGroupIds: JSON? = nil,
            itemList: JSON? = nil,
            locationIds: JSON? = nil,
            operationStatus: JSON? = nil,
            optimizationGoal: JSON? = nil,
            placements: JSON? = nil,
            productSpecificType: JSON? = nil,
            productVideoSpecificType: JSON? = nil,
            promotionDays: JSON? = nil,
            roasBid: JSON? = nil,
            roiProtectionEnabled: JSON? = nil,
            scheduleEndTime: JSON? = nil,
            scheduleStartTime: JSON? = nil,
            scheduleType: JSON? = nil,
            shoppingAdsType: JSON? = nil,
            storeAuthorizedBcId: JSON? = nil,
            storeId: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.advertiserId = advertiserId
            self.affiliatePostsEnabled = affiliatePostsEnabled
            self.ageGroups = ageGroups
            self.autoBudgetEnabled = autoBudgetEnabled
            self.budget = budget
            self.campaignCustomAnchorVideoId = campaignCustomAnchorVideoId
            self.campaignId = campaignId
            self.campaignName = campaignName
            self.customAnchorVideoList = customAnchorVideoList
            self.deepBidType = deepBidType
            self.identityList = identityList
            self.itemGroupIds = itemGroupIds
            self.itemList = itemList
            self.locationIds = locationIds
            self.operationStatus = operationStatus
            self.optimizationGoal = optimizationGoal
            self.placements = placements
            self.productSpecificType = productSpecificType
            self.productVideoSpecificType = productVideoSpecificType
            self.promotionDays = promotionDays
            self.roasBid = roasBid
            self.roiProtectionEnabled = roiProtectionEnabled
            self.scheduleEndTime = scheduleEndTime
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.shoppingAdsType = shoppingAdsType
            self.storeAuthorizedBcId = storeAuthorizedBcId
            self.storeId = storeId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.CustomAnchorVideoList.IdentityInfo.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "BC_AUTH_TT": .bcAuthTt
            case "TTS_TT": .ttsTt
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .bcAuthTt: "BC_AUTH_TT"
        case .ttsTt: "TTS_TT"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.CustomAnchorVideoList.IdentityInfo {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case bcAuthTt
        case ttsTt
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.CustomAnchorVideoList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityInfo: Hashable, Sendable, JSON.Coded {
        public var identityId: String
        public var identityType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.CustomAnchorVideoList.IdentityInfo.IdentityType
        public var identityAuthorizedBcId: String?
        public var identityAuthorizedShopId: String?
        public var storeId: String?

        public init(
            identityId: String,
            identityType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.CustomAnchorVideoList.IdentityInfo.IdentityType,
            identityAuthorizedBcId: String? = nil,
            identityAuthorizedShopId: String? = nil,
            storeId: String? = nil
        ) {
            self.identityId = identityId
            self.identityType = identityType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityAuthorizedShopId = identityAuthorizedShopId
            self.storeId = storeId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList.IdentityInfo.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "BC_AUTH_TT": .bcAuthTt
            case "TTS_TT": .ttsTt
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .bcAuthTt: "BC_AUTH_TT"
        case .ttsTt: "TTS_TT"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList.IdentityInfo {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case bcAuthTt
        case ttsTt
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityInfo: Hashable, Sendable, JSON.Coded {
        public var identityId: String
        public var identityType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList.IdentityInfo.IdentityType
        public var identityAuthorizedBcId: String?
        public var identityAuthorizedShopId: String?
        public var storeId: String?

        public init(
            identityId: String,
            identityType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList.IdentityInfo.IdentityType,
            identityAuthorizedBcId: String? = nil,
            identityAuthorizedShopId: String? = nil,
            storeId: String? = nil
        ) {
            self.identityId = identityId
            self.identityType = identityType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityAuthorizedShopId = identityAuthorizedShopId
            self.storeId = storeId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoInfo: Hashable, Sendable, JSON.Coded {
        public var videoId: String

        public init(videoId: String) {
            self.videoId = videoId
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays.CustomScheduleList.ScheduleType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays.CustomScheduleList {
    public enum ScheduleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case startend = "STARTEND"
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomScheduleList: Hashable, Sendable, JSON.Coded {
        @Absent(TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays.CustomScheduleList.ScheduleType.startend)
        public let scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays.CustomScheduleList.ScheduleType
        public var endDate: String?
        public var startDate: String?

        public init(endDate: String? = nil, startDate: String? = nil) {
            self.endDate = endDate
            self.startDate = startDate
            self.scheduleType = .startend
        }

        private init(scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays.CustomScheduleList.ScheduleType, endDate: String?, startDate: String?) {
            self.scheduleType = scheduleType
            self.endDate = endDate
            self.startDate = startDate
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ScheduleType {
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

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAnchorVideoList: Hashable, Sendable, JSON.Coded {
        public var identityInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.CustomAnchorVideoList.IdentityInfo?
        public var itemId: String?
        public var spuIdList: [String]?

        public init(identityInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.CustomAnchorVideoList.IdentityInfo? = nil, itemId: String? = nil, spuIdList: [String]? = nil) {
            self.identityInfo = identityInfo
            self.itemId = itemId
            self.spuIdList = spuIdList
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemList: Hashable, Sendable, JSON.Coded {
        public var identityInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList.IdentityInfo?
        public var itemId: String?
        public var spuIdList: [String]?
        public var videoInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList.VideoInfo?

        public init(
            identityInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList.IdentityInfo? = nil,
            itemId: String? = nil,
            spuIdList: [String]? = nil,
            videoInfo: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList.VideoInfo? = nil
        ) {
            self.identityInfo = identityInfo
            self.itemId = itemId
            self.spuIdList = spuIdList
            self.videoInfo = videoInfo
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionDays: Hashable, Sendable, JSON.Coded {
        public var autoScheduleEnabled: Bool?
        public var customScheduleList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays.CustomScheduleList]?
        public var isEnabled: Bool?
        public var roasBidMultiplier: Int64?

        public init(
            autoScheduleEnabled: Bool? = nil,
            customScheduleList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays.CustomScheduleList]? = nil,
            isEnabled: Bool? = nil,
            roasBidMultiplier: Int64? = nil
        ) {
            self.autoScheduleEnabled = autoScheduleEnabled
            self.customScheduleList = customScheduleList
            self.isEnabled = isEnabled
            self.roasBidMultiplier = roasBidMultiplier
        }
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Request.Update {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduleFromNow
        case scheduleStartEnd
        case other(String)
    }
}

extension TikTokBusinessContracts1.Campaign.GmvMax.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advertiserId: JSON?
        public var affiliatePostsEnabled: JSON?
        public var ageGroups: JSON?
        public var autoBudgetEnabled: JSON?
        public var budget: JSON?
        public var campaignCustomAnchorVideoId: JSON?
        public var campaignId: JSON?
        public var campaignName: JSON?
        public var customAnchorVideoList: JSON?
        public var deepBidType: JSON?
        public var identityList: JSON?
        public var itemGroupIds: JSON?
        public var itemList: JSON?
        public var locationIds: JSON?
        public var operationStatus: JSON?
        public var optimizationGoal: JSON?
        public var placements: JSON?
        public var productSpecificType: JSON?
        public var productVideoSpecificType: JSON?
        public var promotionDays: JSON?
        public var roasBid: JSON?
        public var roiProtectionEnabled: JSON?
        public var scheduleEndTime: JSON?
        public var scheduleStartTime: JSON?
        public var scheduleType: JSON?
        public var shoppingAdsType: JSON?
        public var storeAuthorizedBcId: JSON?
        public var storeId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            advertiserId: JSON? = nil,
            affiliatePostsEnabled: JSON? = nil,
            ageGroups: JSON? = nil,
            autoBudgetEnabled: JSON? = nil,
            budget: JSON? = nil,
            campaignCustomAnchorVideoId: JSON? = nil,
            campaignId: JSON? = nil,
            campaignName: JSON? = nil,
            customAnchorVideoList: JSON? = nil,
            deepBidType: JSON? = nil,
            identityList: JSON? = nil,
            itemGroupIds: JSON? = nil,
            itemList: JSON? = nil,
            locationIds: JSON? = nil,
            operationStatus: JSON? = nil,
            optimizationGoal: JSON? = nil,
            placements: JSON? = nil,
            productSpecificType: JSON? = nil,
            productVideoSpecificType: JSON? = nil,
            promotionDays: JSON? = nil,
            roasBid: JSON? = nil,
            roiProtectionEnabled: JSON? = nil,
            scheduleEndTime: JSON? = nil,
            scheduleStartTime: JSON? = nil,
            scheduleType: JSON? = nil,
            shoppingAdsType: JSON? = nil,
            storeAuthorizedBcId: JSON? = nil,
            storeId: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.advertiserId = advertiserId
            self.affiliatePostsEnabled = affiliatePostsEnabled
            self.ageGroups = ageGroups
            self.autoBudgetEnabled = autoBudgetEnabled
            self.budget = budget
            self.campaignCustomAnchorVideoId = campaignCustomAnchorVideoId
            self.campaignId = campaignId
            self.campaignName = campaignName
            self.customAnchorVideoList = customAnchorVideoList
            self.deepBidType = deepBidType
            self.identityList = identityList
            self.itemGroupIds = itemGroupIds
            self.itemList = itemList
            self.locationIds = locationIds
            self.operationStatus = operationStatus
            self.optimizationGoal = optimizationGoal
            self.placements = placements
            self.productSpecificType = productSpecificType
            self.productVideoSpecificType = productVideoSpecificType
            self.promotionDays = promotionDays
            self.roasBid = roasBid
            self.roiProtectionEnabled = roiProtectionEnabled
            self.scheduleEndTime = scheduleEndTime
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.shoppingAdsType = shoppingAdsType
            self.storeAuthorizedBcId = storeAuthorizedBcId
            self.storeId = storeId
            self.additional = additional
        }
    }
}
