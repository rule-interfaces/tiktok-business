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

extension TikTokBusinessContracts3.SmartPlus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Adgroup: Adgroup.Interface, Sendable {
        public protocol Interface {
            var status: TikTokBusinessContracts3.SmartPlus.Adgroup.Status { get }
            func create(_ request: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Create
            func get(_ query: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Get
            func update(_ request: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Update
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup: HTTP.Interface {}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/smart_plus/adgroup/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/smart_plus/adgroup/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/smart_plus/adgroup/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup {
    public enum Request {}
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var adgroupName: String
        public var advertiserId: String
        public var billingEvent: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BillingEvent
        public var campaignId: String
        public var optimizationGoal: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OptimizationGoal
        public var promotionType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionType
        public var requestId: String
        public var scheduleStartTime: String
        public var scheduleType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ScheduleType
        public var targetingSpec: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec
        public var appId: String?
        public var attributionEventCount: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.AttributionEventCount?
        public var bidPrice: JSON.Decimal?
        public var bidType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BidType?
        public var budget: JSON.Decimal?
        public var budgetMode: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BudgetMode?
        public var catalogAuthorizedBcId: String?
        public var catalogId: String?
        public var clickAttributionWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ClickAttributionWindow?
        public var commentDisabled: Bool?
        public var conversionBidPrice: JSON.Decimal?
        public var customConversionId: String?
        public var dayparting: String?
        public var deepBidType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepBidType?
        public var deepCpabid: JSON.Decimal?
        public var deepFunnelEventSource: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelEventSource?
        public var deepFunnelEventSourceId: String?
        public var deepFunnelOptimizationEvent: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelOptimizationEvent?
        public var deepFunnelOptimizationStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelOptimizationStatus?
        public var engagedViewAttributionWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.EngagedViewAttributionWindow?
        public var identityAuthorizedBcId: String?
        public var identityId: String?
        public var identityType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.IdentityType?
        public var messageEventSetId: String?
        public var messagingAppAccountId: String?
        public var messagingAppType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.MessagingAppType?
        public var minBudget: JSON.Decimal?
        public var moviePremiereDate: String?
        public var openApiPartner: String?
        public var operationStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OperationStatus?
        public var optimizationEvent: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OptimizationEvent?
        public var phoneInfo: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PhoneInfo?
        public var pixelId: String?
        public var placementType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PlacementType?
        public var placements: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.Placements]?
        public var productSource: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ProductSource?
        public var promotionTargetType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionTargetType?
        public var promotionWebsiteType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionWebsiteType?
        public var roasBid: Double?
        public var scheduleEndTime: String?
        public var shareDisabled: Bool?
        public var suggestionAudienceEnabled: Bool?
        public var targetingOptimizationMode: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingOptimizationMode?
        public var vboWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.VboWindow?
        public var videoDownloadDisabled: Bool?
        public var viewAttributionWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ViewAttributionWindow?
        public var zaloIdType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ZaloIdType?

        @inline(never)
        public init(
            adgroupName: String,
            advertiserId: String,
            billingEvent: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BillingEvent,
            campaignId: String,
            optimizationGoal: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OptimizationGoal,
            promotionType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionType,
            requestId: String,
            scheduleStartTime: String,
            scheduleType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ScheduleType,
            targetingSpec: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec,
            appId: String? = nil,
            attributionEventCount: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.AttributionEventCount? = nil,
            bidPrice: JSON.Decimal? = nil,
            bidType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BidType? = nil,
            budget: JSON.Decimal? = nil,
            budgetMode: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BudgetMode? = nil,
            catalogAuthorizedBcId: String? = nil,
            catalogId: String? = nil,
            clickAttributionWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ClickAttributionWindow? = nil,
            commentDisabled: Bool? = nil,
            conversionBidPrice: JSON.Decimal? = nil,
            customConversionId: String? = nil,
            dayparting: String? = nil,
            deepBidType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepBidType? = nil,
            deepCpabid: JSON.Decimal? = nil,
            deepFunnelEventSource: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelEventSource? = nil,
            deepFunnelEventSourceId: String? = nil,
            deepFunnelOptimizationEvent: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelOptimizationEvent? = nil,
            deepFunnelOptimizationStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelOptimizationStatus? = nil,
            engagedViewAttributionWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.EngagedViewAttributionWindow? = nil,
            identityAuthorizedBcId: String? = nil,
            identityId: String? = nil,
            identityType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.IdentityType? = nil,
            messageEventSetId: String? = nil,
            messagingAppAccountId: String? = nil,
            messagingAppType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.MessagingAppType? = nil,
            minBudget: JSON.Decimal? = nil,
            moviePremiereDate: String? = nil,
            openApiPartner: String? = nil,
            operationStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OperationStatus? = nil,
            optimizationEvent: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OptimizationEvent? = nil,
            phoneInfo: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PhoneInfo? = nil,
            pixelId: String? = nil,
            placementType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PlacementType? = nil,
            placements: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.Placements]? = nil,
            productSource: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ProductSource? = nil,
            promotionTargetType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionTargetType? = nil,
            promotionWebsiteType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionWebsiteType? = nil,
            roasBid: Double? = nil,
            scheduleEndTime: String? = nil,
            shareDisabled: Bool? = nil,
            suggestionAudienceEnabled: Bool? = nil,
            targetingOptimizationMode: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingOptimizationMode? = nil,
            vboWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.VboWindow? = nil,
            videoDownloadDisabled: Bool? = nil,
            viewAttributionWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ViewAttributionWindow? = nil,
            zaloIdType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ZaloIdType? = nil
        ) {
            self.adgroupName = adgroupName
            self.advertiserId = advertiserId
            self.billingEvent = billingEvent
            self.campaignId = campaignId
            self.optimizationGoal = optimizationGoal
            self.promotionType = promotionType
            self.requestId = requestId
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.targetingSpec = targetingSpec
            self.appId = appId
            self.attributionEventCount = attributionEventCount
            self.bidPrice = bidPrice
            self.bidType = bidType
            self.budget = budget
            self.budgetMode = budgetMode
            self.catalogAuthorizedBcId = catalogAuthorizedBcId
            self.catalogId = catalogId
            self.clickAttributionWindow = clickAttributionWindow
            self.commentDisabled = commentDisabled
            self.conversionBidPrice = conversionBidPrice
            self.customConversionId = customConversionId
            self.dayparting = dayparting
            self.deepBidType = deepBidType
            self.deepCpabid = deepCpabid
            self.deepFunnelEventSource = deepFunnelEventSource
            self.deepFunnelEventSourceId = deepFunnelEventSourceId
            self.deepFunnelOptimizationEvent = deepFunnelOptimizationEvent
            self.deepFunnelOptimizationStatus = deepFunnelOptimizationStatus
            self.engagedViewAttributionWindow = engagedViewAttributionWindow
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityId = identityId
            self.identityType = identityType
            self.messageEventSetId = messageEventSetId
            self.messagingAppAccountId = messagingAppAccountId
            self.messagingAppType = messagingAppType
            self.minBudget = minBudget
            self.moviePremiereDate = moviePremiereDate
            self.openApiPartner = openApiPartner
            self.operationStatus = operationStatus
            self.optimizationEvent = optimizationEvent
            self.phoneInfo = phoneInfo
            self.pixelId = pixelId
            self.placementType = placementType
            self.placements = placements
            self.productSource = productSource
            self.promotionTargetType = promotionTargetType
            self.promotionWebsiteType = promotionWebsiteType
            self.roasBid = roasBid
            self.scheduleEndTime = scheduleEndTime
            self.shareDisabled = shareDisabled
            self.suggestionAudienceEnabled = suggestionAudienceEnabled
            self.targetingOptimizationMode = targetingOptimizationMode
            self.vboWindow = vboWindow
            self.videoDownloadDisabled = videoDownloadDisabled
            self.viewAttributionWindow = viewAttributionWindow
            self.zaloIdType = zaloIdType
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?
        public var fields: JSON.Text<[String]>?

        public init(
            advertiserId: String,
            filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering>? = nil,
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var adgroupId: String
        public var advertiserId: String
        public var adgroupName: String?
        public var bidPrice: JSON.Decimal?
        public var budget: JSON.Decimal?
        public var commentDisabled: Bool?
        public var conversionBidPrice: JSON.Decimal?
        public var dayparting: String?
        public var minBudget: JSON.Decimal?
        public var pacing: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.Pacing?
        public var roasBid: Double?
        public var scheduleEndTime: String?
        public var scheduleStartTime: String?
        public var scheduleType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.ScheduleType?
        public var shareDisabled: Bool?
        public var suggestionAudienceEnabled: Bool?
        public var targetingOptimizationMode: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingOptimizationMode?
        public var targetingSpec: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec?
        public var moviePremiereDate: String?

        public init(
            adgroupId: String,
            advertiserId: String,
            adgroupName: String? = nil,
            bidPrice: JSON.Decimal? = nil,
            budget: JSON.Decimal? = nil,
            commentDisabled: Bool? = nil,
            conversionBidPrice: JSON.Decimal? = nil,
            dayparting: String? = nil,
            minBudget: JSON.Decimal? = nil,
            pacing: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.Pacing? = nil,
            roasBid: Double? = nil,
            scheduleEndTime: String? = nil,
            scheduleStartTime: String? = nil,
            scheduleType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.ScheduleType? = nil,
            shareDisabled: Bool? = nil,
            suggestionAudienceEnabled: Bool? = nil,
            targetingOptimizationMode: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingOptimizationMode? = nil,
            targetingSpec: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec? = nil,
            moviePremiereDate: String? = nil
        ) {
            self.adgroupId = adgroupId
            self.advertiserId = advertiserId
            self.adgroupName = adgroupName
            self.bidPrice = bidPrice
            self.budget = budget
            self.commentDisabled = commentDisabled
            self.conversionBidPrice = conversionBidPrice
            self.dayparting = dayparting
            self.minBudget = minBudget
            self.pacing = pacing
            self.roasBid = roasBid
            self.scheduleEndTime = scheduleEndTime
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.shareDisabled = shareDisabled
            self.suggestionAudienceEnabled = suggestionAudienceEnabled
            self.targetingOptimizationMode = targetingOptimizationMode
            self.targetingSpec = targetingSpec
            self.moviePremiereDate = moviePremiereDate
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup {
    public enum Reply {}
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        @inline(never)
        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        @inline(never)
        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.AttributionEventCount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVERY": .every
            case "ONCE": .once
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .every: "EVERY"
        case .once: "ONCE"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BidType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BID_TYPE_CUSTOM": .bidTypeCustom
            case "BID_TYPE_MAX_CONVERSION": .bidTypeMaxConversion
            case "BID_TYPE_NO_BID": .bidTypeNoBid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bidTypeCustom: "BID_TYPE_CUSTOM"
        case .bidTypeMaxConversion: "BID_TYPE_MAX_CONVERSION"
        case .bidTypeNoBid: "BID_TYPE_NO_BID"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BillingEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CPA": .cpa
            case "CPC": .cpc
            case "CPM": .cpm
            case "CPV": .cpv
            case "GD": .gd
            case "OCPM": .ocpm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cpa: "CPA"
        case .cpc: "CPC"
        case .cpm: "CPM"
        case .cpv: "CPV"
        case .gd: "GD"
        case .ocpm: "OCPM"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BudgetMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUDGET_MODE_DAY": .budgetModeDay
            case "BUDGET_MODE_DYNAMIC_DAILY_BUDGET": .budgetModeDynamicDailyBudget
            case "BUDGET_MODE_INFINITE": .budgetModeInfinite
            case "BUDGET_MODE_TOTAL": .budgetModeTotal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .budgetModeDay: "BUDGET_MODE_DAY"
        case .budgetModeDynamicDailyBudget: "BUDGET_MODE_DYNAMIC_DAILY_BUDGET"
        case .budgetModeInfinite: "BUDGET_MODE_INFINITE"
        case .budgetModeTotal: "BUDGET_MODE_TOTAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ClickAttributionWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FOURTEEN_DAYS": .fourteenDays
            case "OFF": .off
            case "ONE_DAY": .oneDay
            case "SEVEN_DAYS": .sevenDays
            case "TWENTY_EIGHT_DAYS": .twentyEightDays
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fourteenDays: "FOURTEEN_DAYS"
        case .off: "OFF"
        case .oneDay: "ONE_DAY"
        case .sevenDays: "SEVEN_DAYS"
        case .twentyEightDays: "TWENTY_EIGHT_DAYS"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepBidType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AEO": .aeo
            case "DEFAULT": .`default`
            case "MIN": .min
            case "PACING": .pacing
            case "VO_HIGHEST_VALUE": .voHighestValue
            case "VO_MIN": .voMin
            case "VO_MIN_ROAS": .voMinRoas
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aeo: "AEO"
        case .`default`: "DEFAULT"
        case .min: "MIN"
        case .pacing: "PACING"
        case .voHighestValue: "VO_HIGHEST_VALUE"
        case .voMin: "VO_MIN"
        case .voMinRoas: "VO_MIN_ROAS"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelEventSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRM": .crm
            case "OFFLINE": .offline
            case "PIXEL": .pixel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crm: "CRM"
        case .offline: "OFFLINE"
        case .pixel: "PIXEL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelOptimizationEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ACTIVE_PAY": .activePay
            case "ACTIVE_REGISTER": .activeRegister
            case "ADD_BILLING": .addBilling
            case "ADD_BOOKSHELF": .addBookshelf
            case "ADD_PAYMENT_INFO": .addPaymentInfo
            case "ADD_TO_WISHLIST": .addToWishlist
            case "ANCHOR_CLICK": .anchorClick
            case "APPLET_DEAL": .appletDeal
            case "APPLICATION_APPROVAL": .applicationApproval
            case "APPOINTMENT_DOWNLOAD_BUTTON": .appointmentDownloadButton
            case "ASCRIPTION_PHONE": .ascriptionPhone
            case "AUTHORIZATION": .authorization
            case "BANKCARD_INFORMATION": .bankcardInformation
            case "BOOST": .boost
            case "BUTTON": .button
            case "CERTIFICATION_INFORMATION": .certificationInformation
            case "CLICK_CALL_DY": .clickCallDy
            case "CLICK_DOWNLOAD": .clickDownload
            case "CLICK_LANDING_PAGE": .clickLandingPage
            case "CLICK_SHOPWINDow": .clickShopwinDow
            case "CLICK_WEBSITE": .clickWebsite
            case "CLUE_CONFIRM": .clueConfirm
            case "CLUE_HIGH_INTENTION": .clueHighIntention
            case "CLUE_INTERFLOW": .clueInterflow
            case "CLUE_PAY_SUCCEED": .cluePaySucceed
            case "COMMENT_ACTION": .commentAction
            case "COMMODITY_CLICK": .commodityClick
            case "COMPLETE_TUTORIAL": .completeTutorial
            case "CONSULT": .consult
            case "CONSULT_CLUE": .consultClue
            case "CONSULT_EFFECTIVE": .consultEffective
            case "CONVERSION_LEADS": .conversionLeads
            case "COUPON": .coupon
            case "CREATE_GAMEROLE": .createGamerole
            case "CUSTOMER_EFFECTIVE": .customerEffective
            case "CUSTOMIZE_PRODUCT": .customizeProduct
            case "DEEP_PURCHASE": .deepPurchase
            case "DESTINATION_VISIT": .destinationVisit
            case "DIALBACK": .dialback
            case "DIALBACK_CONFIRM": .dialbackConfirm
            case "DIALBACK_CONNECT": .dialbackConnect
            case "DOWNLOAD_BUTTON": .downloadButton
            case "DOWNLOAD_DETAIL": .downloadDetail
            case "DOWNLOAD_FINISH": .downloadFinish
            case "DOWNLOAD_START": .downloadStart
            case "EC_CLICK_BUY": .ecClickBuy
            case "EC_CLICK_PRODUCT": .ecClickProduct
            case "EC_CONFRIM_DEAL": .ecConfrimDeal
            case "EC_LIVE_CART": .ecLiveCart
            case "EC_LIVE_CLICK_PRODUCT_ACTION": .ecLiveClickProductAction
            case "EC_LIVE_COMMENT_ACTION": .ecLiveCommentAction
            case "EC_LIVE_ENTER_ACTION": .ecLiveEnterAction
            case "EC_LIVE_FOLLOW_ACTION": .ecLiveFollowAction
            case "EC_LIVE_GIFT_ACTION": .ecLiveGiftAction
            case "EC_LIVE_NATIVE_ACTION": .ecLiveNativeAction
            case "EC_LIVE_ORDER": .ecLiveOrder
            case "EC_LIVE_REDIRECT_TO_STORE_ACTION": .ecLiveRedirectToStoreAction
            case "EC_LIVE_SLIDECART_CLICK_ACTION": .ecLiveSlidecartClickAction
            case "EC_SUBMIT_ORDER": .ecSubmitOrder
            case "EFFECTIVE_COPY": .effectiveCopy
            case "ENGAGED_SESSION": .engagedSession
            case "ENGAGED_VIEW": .engagedView
            case "ENGAGED_VIEW_FIFTEEN": .engagedViewFifteen
            case "ENTER_HOMEPAGE": .enterHomepage
            case "FEED_LIVE_HOMEPAGE": .feedLiveHomepage
            case "FIND_LOCATION": .findLocation
            case "FOLLOW_ACTION": .followAction
            case "FOLLOW_LIVE_ENTER": .followLiveEnter
            case "FOLLOW_VIDEO_PLAY_FINISH": .followVideoPlayFinish
            case "FORM": .form
            case "FORM_ANSWER": .formAnswer
            case "FORM_BUTTON": .formButton
            case "FORM_CONNECT": .formConnect
            case "FORM_DEEP": .formDeep
            case "FORM_DETAIL": .formDetail
            case "GAME_ADDICTION": .gameAddiction
            case "HIGHVALUE_CLUE": .highvalueClue
            case "IDCARD_INFORMATION": .idcardInformation
            case "IMPRESSION_LEVEL_AD_REVENUE": .impressionLevelAdRevenue
            case "INITIATE_ORDER": .initiateOrder
            case "INSTALL_FINISH": .installFinish
            case "INTENTION_CLUE": .intentionClue
            case "INVALID_CLUE": .invalidClue
            case "IN_APP_AD_CLICK": .inAppAdClick
            case "IN_APP_AD_IMPR": .inAppAdImpr
            case "IN_APP_CART": .inAppCart
            case "IN_APP_DETAIL_UV": .inAppDetailUv
            case "IN_APP_ORDER": .inAppOrder
            case "IN_APP_PAY": .inAppPay
            case "IN_APP_UV": .inAppUv
            case "LANDING_PAGE_VIEW": .landingPageView
            case "LAUNCH_APP": .launchApp
            case "LIKE_ACTION": .likeAction
            case "LINK_ACTION": .linkAction
            case "LIVE_APPOINTMENT": .liveAppointment
            case "LIVE_CARD_CLICK": .liveCardClick
            case "LIVE_CLICK_PRODUCT_ACTION": .liveClickProductAction
            case "LIVE_COMMENT_ACTION": .liveCommentAction
            case "LIVE_ENTER_ACTION": .liveEnterAction
            case "LIVE_FOLLOW_ACTION": .liveFollowAction
            case "LIVE_GIFT_ACTION": .liveGiftAction
            case "LIVE_HOMEPAGE": .liveHomepage
            case "LIVE_JOIN_GROUP": .liveJoinGroup
            case "LIVE_NATIVE_ACTION": .liveNativeAction
            case "LIVE_REDIRECT_TO_STORE_ACTION": .liveRedirectToStoreAction
            case "LIVE_ROOM_ACTION": .liveRoomAction
            case "LIVE_SLIDECART_CLICK_ACTION": .liveSlidecartClickAction
            case "LIVE_STAY_TIME": .liveStayTime
            case "LIVE_SUCCESSORDER_ACTION": .liveSuccessorderAction
            case "LIVE_SUCESSORDER_PAY": .liveSucessorderPay
            case "LOAN": .loan
            case "LOAN_APPLY": .loanApply
            case "LOAN_COMPLETION": .loanCompletion
            case "LOAN_CREDIT": .loanCredit
            case "LOCATION_ACTION": .locationAction
            case "LOGIN": .login
            case "LOGIN_ACTION": .loginAction
            case "LONGTERM_CUSTOMER": .longtermCustomer
            case "LOTTERY": .lottery
            case "LT_ROI": .ltRoi
            case "MAP_SEARCH": .mapSearch
            case "MESSAGE": .message
            case "MESSAGE_ACTION": .messageAction
            case "MESSAGE_CLICK": .messageClick
            case "MESSAGE_CLUE": .messageClue
            case "MESSAGE_JOIN_GROUP": .messageJoinGroup
            case "MESSAGE_SELF_SERVICE": .messageSelfService
            case "MESSAGE_SEND": .messageSend
            case "MULTIPLE": .multiple
            case "MULTI_NATIVE_ACTION": .multiNativeAction
            case "NATIVE_ACTION": .nativeAction
            case "NAV_BAR": .navBar
            case "NEW_FOLLOW_ACTION": .newFollowAction
            case "NEXT_DAY_OPEN": .nextDayOpen
            case "NOVEL_CHAPTER": .novelChapter
            case "ON_WEB_ADD_TO_WISHLIST": .onWebAddToWishlist
            case "ON_WEB_CART": .onWebCart
            case "ON_WEB_DETAIL": .onWebDetail
            case "ON_WEB_ORDER": .onWebOrder
            case "ON_WEB_REGISTER": .onWebRegister
            case "ON_WEB_SEARCH": .onWebSearch
            case "ON_WEB_SUBSCRIBE": .onWebSubscribe
            case "OTHER": .other
            case "OTO_PAY": .otoPay
            case "OTO_STAY_TIME": .otoStayTime
            case "PAGE_VIEW": .pageView
            case "PAGE_VISIT": .pageVisit
            case "PAID_CLUE": .paidClue
            case "PAY_ACTION": .payAction
            case "PERSONAL_INFORMATION": .personalInformation
            case "PHONE": .phone
            case "PHONE_BUTTON": .phoneButton
            case "PHONE_CONFIRM": .phoneConfirm
            case "PHONE_CONNECT": .phoneConnect
            case "PHONE_DETAIL": .phoneDetail
            case "PHONE_EFFECTIVE": .phoneEffective
            case "PREFERRED_LEAD": .preferredLead
            case "PREMIUM_PAYMENT": .premiumPayment
            case "PRE_LOAN_CREDIT": .preLoanCredit
            case "PURCHASE_OF_GOODS": .purchaseOfGoods
            case "PURCHASE_ROI": .purchaseRoi
            case "QQ": .qq
            case "RATE": .rate
            case "READING_TIME": .readingTime
            case "REDIRECT": .redirect
            case "REDIRECT_TO_SHOP": .redirectToShop
            case "REDIRECT_TO_STORE": .redirectToStore
            case "REGISTER_ACTION": .registerAction
            case "RESERVATION": .reservation
            case "RSS": .rss
            case "SALES_LEAD": .salesLead
            case "SCHEDULE": .schedule
            case "SEARCH": .search
            case "SEVEN_DAY_OPEN": .sevenDayOpen
            case "SHARE_ACTION": .shareAction
            case "SHOPPING": .shopping
            case "SHOPPING_ACTION": .shoppingAction
            case "SHOPPING_CART": .shoppingCart
            case "START_TRIAL": .startTrial
            case "STAY_TIME": .stayTime
            case "SUBMIT_APPLICATION": .submitApplication
            case "SUBSCRIBE": .subscribe
            case "SUCCESSORDER_ACTION": .successorderAction
            case "SUCCESSORDER_PAY": .successorderPay
            case "UG_EFFECTIVE_ACTION": .ugEffectiveAction
            case "UG_EFFECTIVE_DEAL": .ugEffectiveDeal
            case "UG_EFFECTIVE_SHARE": .ugEffectiveShare
            case "UG_EFFECTIVE_SPEECH": .ugEffectiveSpeech
            case "UG_ROI": .ugRoi
            case "UNLOCK_ACHIEVEMENT": .unlockAchievement
            case "UPDATE_LEVEL": .updateLevel
            case "VIEW": .view
            case "VOTE": .vote
            case "XPATH": .xpath
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .activePay: "ACTIVE_PAY"
        case .activeRegister: "ACTIVE_REGISTER"
        case .addBilling: "ADD_BILLING"
        case .addBookshelf: "ADD_BOOKSHELF"
        case .addPaymentInfo: "ADD_PAYMENT_INFO"
        case .addToWishlist: "ADD_TO_WISHLIST"
        case .anchorClick: "ANCHOR_CLICK"
        case .appletDeal: "APPLET_DEAL"
        case .applicationApproval: "APPLICATION_APPROVAL"
        case .appointmentDownloadButton: "APPOINTMENT_DOWNLOAD_BUTTON"
        case .ascriptionPhone: "ASCRIPTION_PHONE"
        case .authorization: "AUTHORIZATION"
        case .bankcardInformation: "BANKCARD_INFORMATION"
        case .boost: "BOOST"
        case .button: "BUTTON"
        case .certificationInformation: "CERTIFICATION_INFORMATION"
        case .clickCallDy: "CLICK_CALL_DY"
        case .clickDownload: "CLICK_DOWNLOAD"
        case .clickLandingPage: "CLICK_LANDING_PAGE"
        case .clickShopwinDow: "CLICK_SHOPWINDow"
        case .clickWebsite: "CLICK_WEBSITE"
        case .clueConfirm: "CLUE_CONFIRM"
        case .clueHighIntention: "CLUE_HIGH_INTENTION"
        case .clueInterflow: "CLUE_INTERFLOW"
        case .cluePaySucceed: "CLUE_PAY_SUCCEED"
        case .commentAction: "COMMENT_ACTION"
        case .commodityClick: "COMMODITY_CLICK"
        case .completeTutorial: "COMPLETE_TUTORIAL"
        case .consult: "CONSULT"
        case .consultClue: "CONSULT_CLUE"
        case .consultEffective: "CONSULT_EFFECTIVE"
        case .conversionLeads: "CONVERSION_LEADS"
        case .coupon: "COUPON"
        case .createGamerole: "CREATE_GAMEROLE"
        case .customerEffective: "CUSTOMER_EFFECTIVE"
        case .customizeProduct: "CUSTOMIZE_PRODUCT"
        case .deepPurchase: "DEEP_PURCHASE"
        case .destinationVisit: "DESTINATION_VISIT"
        case .dialback: "DIALBACK"
        case .dialbackConfirm: "DIALBACK_CONFIRM"
        case .dialbackConnect: "DIALBACK_CONNECT"
        case .downloadButton: "DOWNLOAD_BUTTON"
        case .downloadDetail: "DOWNLOAD_DETAIL"
        case .downloadFinish: "DOWNLOAD_FINISH"
        case .downloadStart: "DOWNLOAD_START"
        case .ecClickBuy: "EC_CLICK_BUY"
        case .ecClickProduct: "EC_CLICK_PRODUCT"
        case .ecConfrimDeal: "EC_CONFRIM_DEAL"
        case .ecLiveCart: "EC_LIVE_CART"
        case .ecLiveClickProductAction: "EC_LIVE_CLICK_PRODUCT_ACTION"
        case .ecLiveCommentAction: "EC_LIVE_COMMENT_ACTION"
        case .ecLiveEnterAction: "EC_LIVE_ENTER_ACTION"
        case .ecLiveFollowAction: "EC_LIVE_FOLLOW_ACTION"
        case .ecLiveGiftAction: "EC_LIVE_GIFT_ACTION"
        case .ecLiveNativeAction: "EC_LIVE_NATIVE_ACTION"
        case .ecLiveOrder: "EC_LIVE_ORDER"
        case .ecLiveRedirectToStoreAction: "EC_LIVE_REDIRECT_TO_STORE_ACTION"
        case .ecLiveSlidecartClickAction: "EC_LIVE_SLIDECART_CLICK_ACTION"
        case .ecSubmitOrder: "EC_SUBMIT_ORDER"
        case .effectiveCopy: "EFFECTIVE_COPY"
        case .engagedSession: "ENGAGED_SESSION"
        case .engagedView: "ENGAGED_VIEW"
        case .engagedViewFifteen: "ENGAGED_VIEW_FIFTEEN"
        case .enterHomepage: "ENTER_HOMEPAGE"
        case .feedLiveHomepage: "FEED_LIVE_HOMEPAGE"
        case .findLocation: "FIND_LOCATION"
        case .followAction: "FOLLOW_ACTION"
        case .followLiveEnter: "FOLLOW_LIVE_ENTER"
        case .followVideoPlayFinish: "FOLLOW_VIDEO_PLAY_FINISH"
        case .form: "FORM"
        case .formAnswer: "FORM_ANSWER"
        case .formButton: "FORM_BUTTON"
        case .formConnect: "FORM_CONNECT"
        case .formDeep: "FORM_DEEP"
        case .formDetail: "FORM_DETAIL"
        case .gameAddiction: "GAME_ADDICTION"
        case .highvalueClue: "HIGHVALUE_CLUE"
        case .idcardInformation: "IDCARD_INFORMATION"
        case .impressionLevelAdRevenue: "IMPRESSION_LEVEL_AD_REVENUE"
        case .initiateOrder: "INITIATE_ORDER"
        case .installFinish: "INSTALL_FINISH"
        case .intentionClue: "INTENTION_CLUE"
        case .invalidClue: "INVALID_CLUE"
        case .inAppAdClick: "IN_APP_AD_CLICK"
        case .inAppAdImpr: "IN_APP_AD_IMPR"
        case .inAppCart: "IN_APP_CART"
        case .inAppDetailUv: "IN_APP_DETAIL_UV"
        case .inAppOrder: "IN_APP_ORDER"
        case .inAppPay: "IN_APP_PAY"
        case .inAppUv: "IN_APP_UV"
        case .landingPageView: "LANDING_PAGE_VIEW"
        case .launchApp: "LAUNCH_APP"
        case .likeAction: "LIKE_ACTION"
        case .linkAction: "LINK_ACTION"
        case .liveAppointment: "LIVE_APPOINTMENT"
        case .liveCardClick: "LIVE_CARD_CLICK"
        case .liveClickProductAction: "LIVE_CLICK_PRODUCT_ACTION"
        case .liveCommentAction: "LIVE_COMMENT_ACTION"
        case .liveEnterAction: "LIVE_ENTER_ACTION"
        case .liveFollowAction: "LIVE_FOLLOW_ACTION"
        case .liveGiftAction: "LIVE_GIFT_ACTION"
        case .liveHomepage: "LIVE_HOMEPAGE"
        case .liveJoinGroup: "LIVE_JOIN_GROUP"
        case .liveNativeAction: "LIVE_NATIVE_ACTION"
        case .liveRedirectToStoreAction: "LIVE_REDIRECT_TO_STORE_ACTION"
        case .liveRoomAction: "LIVE_ROOM_ACTION"
        case .liveSlidecartClickAction: "LIVE_SLIDECART_CLICK_ACTION"
        case .liveStayTime: "LIVE_STAY_TIME"
        case .liveSuccessorderAction: "LIVE_SUCCESSORDER_ACTION"
        case .liveSucessorderPay: "LIVE_SUCESSORDER_PAY"
        case .loan: "LOAN"
        case .loanApply: "LOAN_APPLY"
        case .loanCompletion: "LOAN_COMPLETION"
        case .loanCredit: "LOAN_CREDIT"
        case .locationAction: "LOCATION_ACTION"
        case .login: "LOGIN"
        case .loginAction: "LOGIN_ACTION"
        case .longtermCustomer: "LONGTERM_CUSTOMER"
        case .lottery: "LOTTERY"
        case .ltRoi: "LT_ROI"
        case .mapSearch: "MAP_SEARCH"
        case .message: "MESSAGE"
        case .messageAction: "MESSAGE_ACTION"
        case .messageClick: "MESSAGE_CLICK"
        case .messageClue: "MESSAGE_CLUE"
        case .messageJoinGroup: "MESSAGE_JOIN_GROUP"
        case .messageSelfService: "MESSAGE_SELF_SERVICE"
        case .messageSend: "MESSAGE_SEND"
        case .multiple: "MULTIPLE"
        case .multiNativeAction: "MULTI_NATIVE_ACTION"
        case .nativeAction: "NATIVE_ACTION"
        case .navBar: "NAV_BAR"
        case .newFollowAction: "NEW_FOLLOW_ACTION"
        case .nextDayOpen: "NEXT_DAY_OPEN"
        case .novelChapter: "NOVEL_CHAPTER"
        case .onWebAddToWishlist: "ON_WEB_ADD_TO_WISHLIST"
        case .onWebCart: "ON_WEB_CART"
        case .onWebDetail: "ON_WEB_DETAIL"
        case .onWebOrder: "ON_WEB_ORDER"
        case .onWebRegister: "ON_WEB_REGISTER"
        case .onWebSearch: "ON_WEB_SEARCH"
        case .onWebSubscribe: "ON_WEB_SUBSCRIBE"
        case .other: "OTHER"
        case .otoPay: "OTO_PAY"
        case .otoStayTime: "OTO_STAY_TIME"
        case .pageView: "PAGE_VIEW"
        case .pageVisit: "PAGE_VISIT"
        case .paidClue: "PAID_CLUE"
        case .payAction: "PAY_ACTION"
        case .personalInformation: "PERSONAL_INFORMATION"
        case .phone: "PHONE"
        case .phoneButton: "PHONE_BUTTON"
        case .phoneConfirm: "PHONE_CONFIRM"
        case .phoneConnect: "PHONE_CONNECT"
        case .phoneDetail: "PHONE_DETAIL"
        case .phoneEffective: "PHONE_EFFECTIVE"
        case .preferredLead: "PREFERRED_LEAD"
        case .premiumPayment: "PREMIUM_PAYMENT"
        case .preLoanCredit: "PRE_LOAN_CREDIT"
        case .purchaseOfGoods: "PURCHASE_OF_GOODS"
        case .purchaseRoi: "PURCHASE_ROI"
        case .qq: "QQ"
        case .rate: "RATE"
        case .readingTime: "READING_TIME"
        case .redirect: "REDIRECT"
        case .redirectToShop: "REDIRECT_TO_SHOP"
        case .redirectToStore: "REDIRECT_TO_STORE"
        case .registerAction: "REGISTER_ACTION"
        case .reservation: "RESERVATION"
        case .rss: "RSS"
        case .salesLead: "SALES_LEAD"
        case .schedule: "SCHEDULE"
        case .search: "SEARCH"
        case .sevenDayOpen: "SEVEN_DAY_OPEN"
        case .shareAction: "SHARE_ACTION"
        case .shopping: "SHOPPING"
        case .shoppingAction: "SHOPPING_ACTION"
        case .shoppingCart: "SHOPPING_CART"
        case .startTrial: "START_TRIAL"
        case .stayTime: "STAY_TIME"
        case .submitApplication: "SUBMIT_APPLICATION"
        case .subscribe: "SUBSCRIBE"
        case .successorderAction: "SUCCESSORDER_ACTION"
        case .successorderPay: "SUCCESSORDER_PAY"
        case .ugEffectiveAction: "UG_EFFECTIVE_ACTION"
        case .ugEffectiveDeal: "UG_EFFECTIVE_DEAL"
        case .ugEffectiveShare: "UG_EFFECTIVE_SHARE"
        case .ugEffectiveSpeech: "UG_EFFECTIVE_SPEECH"
        case .ugRoi: "UG_ROI"
        case .unlockAchievement: "UNLOCK_ACHIEVEMENT"
        case .updateLevel: "UPDATE_LEVEL"
        case .view: "VIEW"
        case .vote: "VOTE"
        case .xpath: "XPATH"
        case .otherValue(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelOptimizationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OFF": .off
            case "ON": .on
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "OFF"
        case .on: "ON"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.EngagedViewAttributionWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FOURTEEN_DAYS": .fourteenDays
            case "OFF": .off
            case "ONE_DAY": .oneDay
            case "SEVEN_DAYS": .sevenDays
            case "TWENTY_EIGHT_DAYS": .twentyEightDays
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fourteenDays: "FOURTEEN_DAYS"
        case .off: "OFF"
        case .oneDay: "ONE_DAY"
        case .sevenDays: "SEVEN_DAYS"
        case .twentyEightDays: "TWENTY_EIGHT_DAYS"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BC_AUTH_TT": .bcAuthTt
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bcAuthTt: "BC_AUTH_TT"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.MessagingAppType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IM_URL": .imUrl
            case "LINE": .line
            case "MESSENGER": .messenger
            case "WHATSAPP": .whatsapp
            case "ZALO": .zalo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imUrl: "IM_URL"
        case .line: "LINE"
        case .messenger: "MESSENGER"
        case .whatsapp: "WHATSAPP"
        case .zalo: "ZALO"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OperationStatus {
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OptimizationEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ACTIVE_PAY": .activePay
            case "ACTIVE_REGISTER": .activeRegister
            case "ADD_BILLING": .addBilling
            case "ADD_BOOKSHELF": .addBookshelf
            case "ADD_PAYMENT_INFO": .addPaymentInfo
            case "ADD_TO_WISHLIST": .addToWishlist
            case "ANCHOR_CLICK": .anchorClick
            case "APPLET_DEAL": .appletDeal
            case "APPLICATION_APPROVAL": .applicationApproval
            case "APPOINTMENT_DOWNLOAD_BUTTON": .appointmentDownloadButton
            case "ASCRIPTION_PHONE": .ascriptionPhone
            case "AUTHORIZATION": .authorization
            case "BANKCARD_INFORMATION": .bankcardInformation
            case "BOOST": .boost
            case "BUTTON": .button
            case "CERTIFICATION_INFORMATION": .certificationInformation
            case "CLICK_CALL_DY": .clickCallDy
            case "CLICK_DOWNLOAD": .clickDownload
            case "CLICK_LANDING_PAGE": .clickLandingPage
            case "CLICK_SHOPWINDow": .clickShopwinDow
            case "CLICK_WEBSITE": .clickWebsite
            case "CLUE_CONFIRM": .clueConfirm
            case "CLUE_HIGH_INTENTION": .clueHighIntention
            case "CLUE_INTERFLOW": .clueInterflow
            case "CLUE_PAY_SUCCEED": .cluePaySucceed
            case "COMMENT_ACTION": .commentAction
            case "COMMODITY_CLICK": .commodityClick
            case "COMPLETE_TUTORIAL": .completeTutorial
            case "CONSULT": .consult
            case "CONSULT_CLUE": .consultClue
            case "CONSULT_EFFECTIVE": .consultEffective
            case "CONVERSION_LEADS": .conversionLeads
            case "COUPON": .coupon
            case "CREATE_GAMEROLE": .createGamerole
            case "CUSTOMER_EFFECTIVE": .customerEffective
            case "CUSTOMIZE_PRODUCT": .customizeProduct
            case "DEEP_PURCHASE": .deepPurchase
            case "DESTINATION_VISIT": .destinationVisit
            case "DIALBACK": .dialback
            case "DIALBACK_CONFIRM": .dialbackConfirm
            case "DIALBACK_CONNECT": .dialbackConnect
            case "DOWNLOAD_BUTTON": .downloadButton
            case "DOWNLOAD_DETAIL": .downloadDetail
            case "DOWNLOAD_FINISH": .downloadFinish
            case "DOWNLOAD_START": .downloadStart
            case "EC_CLICK_BUY": .ecClickBuy
            case "EC_CLICK_PRODUCT": .ecClickProduct
            case "EC_CONFRIM_DEAL": .ecConfrimDeal
            case "EC_LIVE_CART": .ecLiveCart
            case "EC_LIVE_CLICK_PRODUCT_ACTION": .ecLiveClickProductAction
            case "EC_LIVE_COMMENT_ACTION": .ecLiveCommentAction
            case "EC_LIVE_ENTER_ACTION": .ecLiveEnterAction
            case "EC_LIVE_FOLLOW_ACTION": .ecLiveFollowAction
            case "EC_LIVE_GIFT_ACTION": .ecLiveGiftAction
            case "EC_LIVE_NATIVE_ACTION": .ecLiveNativeAction
            case "EC_LIVE_ORDER": .ecLiveOrder
            case "EC_LIVE_REDIRECT_TO_STORE_ACTION": .ecLiveRedirectToStoreAction
            case "EC_LIVE_SLIDECART_CLICK_ACTION": .ecLiveSlidecartClickAction
            case "EC_SUBMIT_ORDER": .ecSubmitOrder
            case "EFFECTIVE_COPY": .effectiveCopy
            case "ENGAGED_SESSION": .engagedSession
            case "ENGAGED_VIEW": .engagedView
            case "ENGAGED_VIEW_FIFTEEN": .engagedViewFifteen
            case "ENTER_HOMEPAGE": .enterHomepage
            case "FEED_LIVE_HOMEPAGE": .feedLiveHomepage
            case "FIND_LOCATION": .findLocation
            case "FOLLOW_ACTION": .followAction
            case "FOLLOW_LIVE_ENTER": .followLiveEnter
            case "FOLLOW_VIDEO_PLAY_FINISH": .followVideoPlayFinish
            case "FORM": .form
            case "FORM_ANSWER": .formAnswer
            case "FORM_BUTTON": .formButton
            case "FORM_CONNECT": .formConnect
            case "FORM_DEEP": .formDeep
            case "FORM_DETAIL": .formDetail
            case "GAME_ADDICTION": .gameAddiction
            case "HIGHVALUE_CLUE": .highvalueClue
            case "IDCARD_INFORMATION": .idcardInformation
            case "IMPRESSION_LEVEL_AD_REVENUE": .impressionLevelAdRevenue
            case "INITIATE_ORDER": .initiateOrder
            case "INSTALL_FINISH": .installFinish
            case "INTENTION_CLUE": .intentionClue
            case "INVALID_CLUE": .invalidClue
            case "IN_APP_AD_CLICK": .inAppAdClick
            case "IN_APP_AD_IMPR": .inAppAdImpr
            case "IN_APP_CART": .inAppCart
            case "IN_APP_DETAIL_UV": .inAppDetailUv
            case "IN_APP_ORDER": .inAppOrder
            case "IN_APP_PAY": .inAppPay
            case "IN_APP_UV": .inAppUv
            case "LANDING_PAGE_VIEW": .landingPageView
            case "LAUNCH_APP": .launchApp
            case "LIKE_ACTION": .likeAction
            case "LINK_ACTION": .linkAction
            case "LIVE_APPOINTMENT": .liveAppointment
            case "LIVE_CARD_CLICK": .liveCardClick
            case "LIVE_CLICK_PRODUCT_ACTION": .liveClickProductAction
            case "LIVE_COMMENT_ACTION": .liveCommentAction
            case "LIVE_ENTER_ACTION": .liveEnterAction
            case "LIVE_FOLLOW_ACTION": .liveFollowAction
            case "LIVE_GIFT_ACTION": .liveGiftAction
            case "LIVE_HOMEPAGE": .liveHomepage
            case "LIVE_JOIN_GROUP": .liveJoinGroup
            case "LIVE_NATIVE_ACTION": .liveNativeAction
            case "LIVE_REDIRECT_TO_STORE_ACTION": .liveRedirectToStoreAction
            case "LIVE_ROOM_ACTION": .liveRoomAction
            case "LIVE_SLIDECART_CLICK_ACTION": .liveSlidecartClickAction
            case "LIVE_STAY_TIME": .liveStayTime
            case "LIVE_SUCCESSORDER_ACTION": .liveSuccessorderAction
            case "LIVE_SUCESSORDER_PAY": .liveSucessorderPay
            case "LOAN": .loan
            case "LOAN_APPLY": .loanApply
            case "LOAN_COMPLETION": .loanCompletion
            case "LOAN_CREDIT": .loanCredit
            case "LOCATION_ACTION": .locationAction
            case "LOGIN": .login
            case "LOGIN_ACTION": .loginAction
            case "LONGTERM_CUSTOMER": .longtermCustomer
            case "LOTTERY": .lottery
            case "LT_ROI": .ltRoi
            case "MAP_SEARCH": .mapSearch
            case "MESSAGE": .message
            case "MESSAGE_ACTION": .messageAction
            case "MESSAGE_CLICK": .messageClick
            case "MESSAGE_CLUE": .messageClue
            case "MESSAGE_JOIN_GROUP": .messageJoinGroup
            case "MESSAGE_SELF_SERVICE": .messageSelfService
            case "MESSAGE_SEND": .messageSend
            case "MULTIPLE": .multiple
            case "MULTI_NATIVE_ACTION": .multiNativeAction
            case "NATIVE_ACTION": .nativeAction
            case "NAV_BAR": .navBar
            case "NEW_FOLLOW_ACTION": .newFollowAction
            case "NEXT_DAY_OPEN": .nextDayOpen
            case "NOVEL_CHAPTER": .novelChapter
            case "ON_WEB_ADD_TO_WISHLIST": .onWebAddToWishlist
            case "ON_WEB_CART": .onWebCart
            case "ON_WEB_DETAIL": .onWebDetail
            case "ON_WEB_ORDER": .onWebOrder
            case "ON_WEB_REGISTER": .onWebRegister
            case "ON_WEB_SEARCH": .onWebSearch
            case "ON_WEB_SUBSCRIBE": .onWebSubscribe
            case "OTHER": .other
            case "OTO_PAY": .otoPay
            case "OTO_STAY_TIME": .otoStayTime
            case "PAGE_VIEW": .pageView
            case "PAGE_VISIT": .pageVisit
            case "PAID_CLUE": .paidClue
            case "PAY_ACTION": .payAction
            case "PERSONAL_INFORMATION": .personalInformation
            case "PHONE": .phone
            case "PHONE_BUTTON": .phoneButton
            case "PHONE_CONFIRM": .phoneConfirm
            case "PHONE_CONNECT": .phoneConnect
            case "PHONE_DETAIL": .phoneDetail
            case "PHONE_EFFECTIVE": .phoneEffective
            case "PREFERRED_LEAD": .preferredLead
            case "PREMIUM_PAYMENT": .premiumPayment
            case "PRE_LOAN_CREDIT": .preLoanCredit
            case "PURCHASE_OF_GOODS": .purchaseOfGoods
            case "PURCHASE_ROI": .purchaseRoi
            case "QQ": .qq
            case "RATE": .rate
            case "READING_TIME": .readingTime
            case "REDIRECT": .redirect
            case "REDIRECT_TO_SHOP": .redirectToShop
            case "REDIRECT_TO_STORE": .redirectToStore
            case "REGISTER_ACTION": .registerAction
            case "RESERVATION": .reservation
            case "RSS": .rss
            case "SALES_LEAD": .salesLead
            case "SCHEDULE": .schedule
            case "SEARCH": .search
            case "SEVEN_DAY_OPEN": .sevenDayOpen
            case "SHARE_ACTION": .shareAction
            case "SHOPPING": .shopping
            case "SHOPPING_ACTION": .shoppingAction
            case "SHOPPING_CART": .shoppingCart
            case "START_TRIAL": .startTrial
            case "STAY_TIME": .stayTime
            case "SUBMIT_APPLICATION": .submitApplication
            case "SUBSCRIBE": .subscribe
            case "SUCCESSORDER_ACTION": .successorderAction
            case "SUCCESSORDER_PAY": .successorderPay
            case "UG_EFFECTIVE_ACTION": .ugEffectiveAction
            case "UG_EFFECTIVE_DEAL": .ugEffectiveDeal
            case "UG_EFFECTIVE_SHARE": .ugEffectiveShare
            case "UG_EFFECTIVE_SPEECH": .ugEffectiveSpeech
            case "UG_ROI": .ugRoi
            case "UNLOCK_ACHIEVEMENT": .unlockAchievement
            case "UPDATE_LEVEL": .updateLevel
            case "VIEW": .view
            case "VOTE": .vote
            case "XPATH": .xpath
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .activePay: "ACTIVE_PAY"
        case .activeRegister: "ACTIVE_REGISTER"
        case .addBilling: "ADD_BILLING"
        case .addBookshelf: "ADD_BOOKSHELF"
        case .addPaymentInfo: "ADD_PAYMENT_INFO"
        case .addToWishlist: "ADD_TO_WISHLIST"
        case .anchorClick: "ANCHOR_CLICK"
        case .appletDeal: "APPLET_DEAL"
        case .applicationApproval: "APPLICATION_APPROVAL"
        case .appointmentDownloadButton: "APPOINTMENT_DOWNLOAD_BUTTON"
        case .ascriptionPhone: "ASCRIPTION_PHONE"
        case .authorization: "AUTHORIZATION"
        case .bankcardInformation: "BANKCARD_INFORMATION"
        case .boost: "BOOST"
        case .button: "BUTTON"
        case .certificationInformation: "CERTIFICATION_INFORMATION"
        case .clickCallDy: "CLICK_CALL_DY"
        case .clickDownload: "CLICK_DOWNLOAD"
        case .clickLandingPage: "CLICK_LANDING_PAGE"
        case .clickShopwinDow: "CLICK_SHOPWINDow"
        case .clickWebsite: "CLICK_WEBSITE"
        case .clueConfirm: "CLUE_CONFIRM"
        case .clueHighIntention: "CLUE_HIGH_INTENTION"
        case .clueInterflow: "CLUE_INTERFLOW"
        case .cluePaySucceed: "CLUE_PAY_SUCCEED"
        case .commentAction: "COMMENT_ACTION"
        case .commodityClick: "COMMODITY_CLICK"
        case .completeTutorial: "COMPLETE_TUTORIAL"
        case .consult: "CONSULT"
        case .consultClue: "CONSULT_CLUE"
        case .consultEffective: "CONSULT_EFFECTIVE"
        case .conversionLeads: "CONVERSION_LEADS"
        case .coupon: "COUPON"
        case .createGamerole: "CREATE_GAMEROLE"
        case .customerEffective: "CUSTOMER_EFFECTIVE"
        case .customizeProduct: "CUSTOMIZE_PRODUCT"
        case .deepPurchase: "DEEP_PURCHASE"
        case .destinationVisit: "DESTINATION_VISIT"
        case .dialback: "DIALBACK"
        case .dialbackConfirm: "DIALBACK_CONFIRM"
        case .dialbackConnect: "DIALBACK_CONNECT"
        case .downloadButton: "DOWNLOAD_BUTTON"
        case .downloadDetail: "DOWNLOAD_DETAIL"
        case .downloadFinish: "DOWNLOAD_FINISH"
        case .downloadStart: "DOWNLOAD_START"
        case .ecClickBuy: "EC_CLICK_BUY"
        case .ecClickProduct: "EC_CLICK_PRODUCT"
        case .ecConfrimDeal: "EC_CONFRIM_DEAL"
        case .ecLiveCart: "EC_LIVE_CART"
        case .ecLiveClickProductAction: "EC_LIVE_CLICK_PRODUCT_ACTION"
        case .ecLiveCommentAction: "EC_LIVE_COMMENT_ACTION"
        case .ecLiveEnterAction: "EC_LIVE_ENTER_ACTION"
        case .ecLiveFollowAction: "EC_LIVE_FOLLOW_ACTION"
        case .ecLiveGiftAction: "EC_LIVE_GIFT_ACTION"
        case .ecLiveNativeAction: "EC_LIVE_NATIVE_ACTION"
        case .ecLiveOrder: "EC_LIVE_ORDER"
        case .ecLiveRedirectToStoreAction: "EC_LIVE_REDIRECT_TO_STORE_ACTION"
        case .ecLiveSlidecartClickAction: "EC_LIVE_SLIDECART_CLICK_ACTION"
        case .ecSubmitOrder: "EC_SUBMIT_ORDER"
        case .effectiveCopy: "EFFECTIVE_COPY"
        case .engagedSession: "ENGAGED_SESSION"
        case .engagedView: "ENGAGED_VIEW"
        case .engagedViewFifteen: "ENGAGED_VIEW_FIFTEEN"
        case .enterHomepage: "ENTER_HOMEPAGE"
        case .feedLiveHomepage: "FEED_LIVE_HOMEPAGE"
        case .findLocation: "FIND_LOCATION"
        case .followAction: "FOLLOW_ACTION"
        case .followLiveEnter: "FOLLOW_LIVE_ENTER"
        case .followVideoPlayFinish: "FOLLOW_VIDEO_PLAY_FINISH"
        case .form: "FORM"
        case .formAnswer: "FORM_ANSWER"
        case .formButton: "FORM_BUTTON"
        case .formConnect: "FORM_CONNECT"
        case .formDeep: "FORM_DEEP"
        case .formDetail: "FORM_DETAIL"
        case .gameAddiction: "GAME_ADDICTION"
        case .highvalueClue: "HIGHVALUE_CLUE"
        case .idcardInformation: "IDCARD_INFORMATION"
        case .impressionLevelAdRevenue: "IMPRESSION_LEVEL_AD_REVENUE"
        case .initiateOrder: "INITIATE_ORDER"
        case .installFinish: "INSTALL_FINISH"
        case .intentionClue: "INTENTION_CLUE"
        case .invalidClue: "INVALID_CLUE"
        case .inAppAdClick: "IN_APP_AD_CLICK"
        case .inAppAdImpr: "IN_APP_AD_IMPR"
        case .inAppCart: "IN_APP_CART"
        case .inAppDetailUv: "IN_APP_DETAIL_UV"
        case .inAppOrder: "IN_APP_ORDER"
        case .inAppPay: "IN_APP_PAY"
        case .inAppUv: "IN_APP_UV"
        case .landingPageView: "LANDING_PAGE_VIEW"
        case .launchApp: "LAUNCH_APP"
        case .likeAction: "LIKE_ACTION"
        case .linkAction: "LINK_ACTION"
        case .liveAppointment: "LIVE_APPOINTMENT"
        case .liveCardClick: "LIVE_CARD_CLICK"
        case .liveClickProductAction: "LIVE_CLICK_PRODUCT_ACTION"
        case .liveCommentAction: "LIVE_COMMENT_ACTION"
        case .liveEnterAction: "LIVE_ENTER_ACTION"
        case .liveFollowAction: "LIVE_FOLLOW_ACTION"
        case .liveGiftAction: "LIVE_GIFT_ACTION"
        case .liveHomepage: "LIVE_HOMEPAGE"
        case .liveJoinGroup: "LIVE_JOIN_GROUP"
        case .liveNativeAction: "LIVE_NATIVE_ACTION"
        case .liveRedirectToStoreAction: "LIVE_REDIRECT_TO_STORE_ACTION"
        case .liveRoomAction: "LIVE_ROOM_ACTION"
        case .liveSlidecartClickAction: "LIVE_SLIDECART_CLICK_ACTION"
        case .liveStayTime: "LIVE_STAY_TIME"
        case .liveSuccessorderAction: "LIVE_SUCCESSORDER_ACTION"
        case .liveSucessorderPay: "LIVE_SUCESSORDER_PAY"
        case .loan: "LOAN"
        case .loanApply: "LOAN_APPLY"
        case .loanCompletion: "LOAN_COMPLETION"
        case .loanCredit: "LOAN_CREDIT"
        case .locationAction: "LOCATION_ACTION"
        case .login: "LOGIN"
        case .loginAction: "LOGIN_ACTION"
        case .longtermCustomer: "LONGTERM_CUSTOMER"
        case .lottery: "LOTTERY"
        case .ltRoi: "LT_ROI"
        case .mapSearch: "MAP_SEARCH"
        case .message: "MESSAGE"
        case .messageAction: "MESSAGE_ACTION"
        case .messageClick: "MESSAGE_CLICK"
        case .messageClue: "MESSAGE_CLUE"
        case .messageJoinGroup: "MESSAGE_JOIN_GROUP"
        case .messageSelfService: "MESSAGE_SELF_SERVICE"
        case .messageSend: "MESSAGE_SEND"
        case .multiple: "MULTIPLE"
        case .multiNativeAction: "MULTI_NATIVE_ACTION"
        case .nativeAction: "NATIVE_ACTION"
        case .navBar: "NAV_BAR"
        case .newFollowAction: "NEW_FOLLOW_ACTION"
        case .nextDayOpen: "NEXT_DAY_OPEN"
        case .novelChapter: "NOVEL_CHAPTER"
        case .onWebAddToWishlist: "ON_WEB_ADD_TO_WISHLIST"
        case .onWebCart: "ON_WEB_CART"
        case .onWebDetail: "ON_WEB_DETAIL"
        case .onWebOrder: "ON_WEB_ORDER"
        case .onWebRegister: "ON_WEB_REGISTER"
        case .onWebSearch: "ON_WEB_SEARCH"
        case .onWebSubscribe: "ON_WEB_SUBSCRIBE"
        case .other: "OTHER"
        case .otoPay: "OTO_PAY"
        case .otoStayTime: "OTO_STAY_TIME"
        case .pageView: "PAGE_VIEW"
        case .pageVisit: "PAGE_VISIT"
        case .paidClue: "PAID_CLUE"
        case .payAction: "PAY_ACTION"
        case .personalInformation: "PERSONAL_INFORMATION"
        case .phone: "PHONE"
        case .phoneButton: "PHONE_BUTTON"
        case .phoneConfirm: "PHONE_CONFIRM"
        case .phoneConnect: "PHONE_CONNECT"
        case .phoneDetail: "PHONE_DETAIL"
        case .phoneEffective: "PHONE_EFFECTIVE"
        case .preferredLead: "PREFERRED_LEAD"
        case .premiumPayment: "PREMIUM_PAYMENT"
        case .preLoanCredit: "PRE_LOAN_CREDIT"
        case .purchaseOfGoods: "PURCHASE_OF_GOODS"
        case .purchaseRoi: "PURCHASE_ROI"
        case .qq: "QQ"
        case .rate: "RATE"
        case .readingTime: "READING_TIME"
        case .redirect: "REDIRECT"
        case .redirectToShop: "REDIRECT_TO_SHOP"
        case .redirectToStore: "REDIRECT_TO_STORE"
        case .registerAction: "REGISTER_ACTION"
        case .reservation: "RESERVATION"
        case .rss: "RSS"
        case .salesLead: "SALES_LEAD"
        case .schedule: "SCHEDULE"
        case .search: "SEARCH"
        case .sevenDayOpen: "SEVEN_DAY_OPEN"
        case .shareAction: "SHARE_ACTION"
        case .shopping: "SHOPPING"
        case .shoppingAction: "SHOPPING_ACTION"
        case .shoppingCart: "SHOPPING_CART"
        case .startTrial: "START_TRIAL"
        case .stayTime: "STAY_TIME"
        case .submitApplication: "SUBMIT_APPLICATION"
        case .subscribe: "SUBSCRIBE"
        case .successorderAction: "SUCCESSORDER_ACTION"
        case .successorderPay: "SUCCESSORDER_PAY"
        case .ugEffectiveAction: "UG_EFFECTIVE_ACTION"
        case .ugEffectiveDeal: "UG_EFFECTIVE_DEAL"
        case .ugEffectiveShare: "UG_EFFECTIVE_SHARE"
        case .ugEffectiveSpeech: "UG_EFFECTIVE_SPEECH"
        case .ugRoi: "UG_ROI"
        case .unlockAchievement: "UNLOCK_ACHIEVEMENT"
        case .updateLevel: "UPDATE_LEVEL"
        case .view: "VIEW"
        case .vote: "VOTE"
        case .xpath: "XPATH"
        case .otherValue(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OptimizationGoal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANCHOR_CLICK": .anchorClick
            case "ANCHOR_CLICK_PURCHASE": .anchorClickPurchase
            case "AUTOMATED_VALUE": .automatedValue
            case "CLICK": .click
            case "CONVERSATION": .conversation
            case "CONVERSION_LEADS": .conversionLeads
            case "CONVERT": .convert
            case "DESTINATION_VISIT": .destinationVisit
            case "ENGAGED_VIEW": .engagedView
            case "ENGAGED_VIEW_FIFTEEM": .engagedViewFifteem
            case "FOLLOWERS": .followers
            case "INSTALL": .install
            case "IN_APP_EVENT": .inAppEvent
            case "LEAD_GENERATION": .leadGeneration
            case "MESSAGE": .message
            case "MT_LIVE_FOLLOW": .mtLiveFollow
            case "MT_LIVE_ROOM": .mtLiveRoom
            case "MT_LIVE_SHOPPING": .mtLiveShopping
            case "PAGE_VISIT": .pageVisit
            case "POST_ENGAGEMNT": .postEngagemnt
            case "PREFERRED_LEAD": .preferredLead
            case "PRODUCT_CLICK_IN_LIVE": .productClickInLive
            case "PROFILE_VIEWS": .profileViews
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
        case .anchorClick: "ANCHOR_CLICK"
        case .anchorClickPurchase: "ANCHOR_CLICK_PURCHASE"
        case .automatedValue: "AUTOMATED_VALUE"
        case .click: "CLICK"
        case .conversation: "CONVERSATION"
        case .conversionLeads: "CONVERSION_LEADS"
        case .convert: "CONVERT"
        case .destinationVisit: "DESTINATION_VISIT"
        case .engagedView: "ENGAGED_VIEW"
        case .engagedViewFifteem: "ENGAGED_VIEW_FIFTEEM"
        case .followers: "FOLLOWERS"
        case .install: "INSTALL"
        case .inAppEvent: "IN_APP_EVENT"
        case .leadGeneration: "LEAD_GENERATION"
        case .message: "MESSAGE"
        case .mtLiveFollow: "MT_LIVE_FOLLOW"
        case .mtLiveRoom: "MT_LIVE_ROOM"
        case .mtLiveShopping: "MT_LIVE_SHOPPING"
        case .pageVisit: "PAGE_VISIT"
        case .postEngagemnt: "POST_ENGAGEMNT"
        case .preferredLead: "PREFERRED_LEAD"
        case .productClickInLive: "PRODUCT_CLICK_IN_LIVE"
        case .profileViews: "PROFILE_VIEWS"
        case .reach: "REACH"
        case .show: "SHOW"
        case .trafficLandingPageView: "TRAFFIC_LANDING_PAGE_VIEW"
        case .value: "VALUE"
        case .videoView: "VIDEO_VIEW"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PlacementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLACEMENT_TYPE_AUTOMATIC": .placementTypeAutomatic
            case "PLACEMENT_TYPE_NORMAL": .placementTypeNormal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .placementTypeAutomatic: "PLACEMENT_TYPE_AUTOMATIC"
        case .placementTypeNormal: "PLACEMENT_TYPE_NORMAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.Placements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLACEMENT_GLOBAL_APP_BUNDLE": .placementGlobalAppBundle
            case "PLACEMENT_PANGLE": .placementPangle
            case "PLACEMENT_TIKTOK": .placementTiktok
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .placementGlobalAppBundle: "PLACEMENT_GLOBAL_APP_BUNDLE"
        case .placementPangle: "PLACEMENT_PANGLE"
        case .placementTiktok: "PLACEMENT_TIKTOK"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ProductSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CATALOG": .catalog
            case "SHOWCASE": .showcase
            case "STORE": .store
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .catalog: "CATALOG"
        case .showcase: "SHOWCASE"
        case .store: "STORE"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionTargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXTERNAL_WEBSITE": .externalWebsite
            case "INSTANT_PAGE": .instantPage
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .externalWebsite: "EXTERNAL_WEBSITE"
        case .instantPage: "INSTANT_PAGE"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AEO_APK": .aeoApk
            case "APP_ANDROID": .appAndroid
            case "APP_IOS": .appIos
            case "LEAD_GENERATION": .leadGeneration
            case "LEAD_GEN_CLICK_TO_CALL": .leadGenClickToCall
            case "LEAD_GEN_CLICK_TO_SOCIAL_MEDIA_APP_MESSAGE": .leadGenClickToSocialMediaAppMessage
            case "LEAD_GEN_CLICK_TO_TT_DIRECT_MESSAGE": .leadGenClickToTtDirectMessage
            case "LIVE_SHOPPING": .liveShopping
            case "MINI_APP": .miniApp
            case "PRODUCT_SHOPPING": .productShopping
            case "TIKTOK_SHOP": .tiktokShop
            case "VIDEO_SHOPPING": .videoShopping
            case "WEBSITE": .website
            case "WEBSITE_OR_DISPLAY": .websiteOrDisplay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aeoApk: "AEO_APK"
        case .appAndroid: "APP_ANDROID"
        case .appIos: "APP_IOS"
        case .leadGeneration: "LEAD_GENERATION"
        case .leadGenClickToCall: "LEAD_GEN_CLICK_TO_CALL"
        case .leadGenClickToSocialMediaAppMessage: "LEAD_GEN_CLICK_TO_SOCIAL_MEDIA_APP_MESSAGE"
        case .leadGenClickToTtDirectMessage: "LEAD_GEN_CLICK_TO_TT_DIRECT_MESSAGE"
        case .liveShopping: "LIVE_SHOPPING"
        case .miniApp: "MINI_APP"
        case .productShopping: "PRODUCT_SHOPPING"
        case .tiktokShop: "TIKTOK_SHOP"
        case .videoShopping: "VIDEO_SHOPPING"
        case .website: "WEBSITE"
        case .websiteOrDisplay: "WEBSITE_OR_DISPLAY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionWebsiteType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TIKTOK_NATIVE_PAGE": .tiktokNativePage
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tiktokNativePage: "TIKTOK_NATIVE_PAGE"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ScheduleType {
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingOptimizationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTOMATIC": .automatic
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "AUTOMATIC"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Actions.ActionScene {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATOR_RELATED": .creatorRelated
            case "HASHTAG_RELATED": .hashtagRelated
            case "VIDEO_RELATED": .videoRelated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creatorRelated: "CREATOR_RELATED"
        case .hashtagRelated: "HASHTAG_RELATED"
        case .videoRelated: "VIDEO_RELATED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Actions.VideoUserActions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMENTED": .commented
            case "FOLLOWING": .following
            case "LIKED": .liked
            case "SHARED": .shared
            case "VIEW_HASHTAG": .viewHashtag
            case "VIEW_HOMEPAGE": .viewHomepage
            case "WATCHED_TO_END": .watchedToEnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commented: "COMMENTED"
        case .following: "FOLLOWING"
        case .liked: "LIKED"
        case .shared: "SHARED"
        case .viewHashtag: "VIEW_HASHTAG"
        case .viewHomepage: "VIEW_HOMEPAGE"
        case .watchedToEnd: "WATCHED_TO_END"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Actions {
    public enum ActionScene: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creatorRelated
        case hashtagRelated
        case videoRelated
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Actions {
    public enum VideoUserActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commented
        case following
        case liked
        case shared
        case viewHashtag
        case viewHomepage
        case watchedToEnd
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.AgeGroups {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AGE_13_17": .age1317
            case "AGE_18_24": .age1824
            case "AGE_25_34": .age2534
            case "AGE_35_44": .age3544
            case "AGE_45_54": .age4554
            case "AGE_55_100": .age55100
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .age1317: "AGE_13_17"
        case .age1824: "AGE_18_24"
        case .age2534: "AGE_25_34"
        case .age3544: "AGE_35_44"
        case .age4554: "AGE_45_54"
        case .age55100: "AGE_55_100"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.AppTargetingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROSPECT": .prospect
            case "RETARGETING": .retargeting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prospect: "PROSPECT"
        case .retargeting: "RETARGETING"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Gender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENDER_FEMALE": .genderFemale
            case "GENDER_MALE": .genderMale
            case "GENDER_UNLIMITED": .genderUnlimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .genderFemale: "GENDER_FEMALE"
        case .genderMale: "GENDER_MALE"
        case .genderUnlimited: "GENDER_UNLIMITED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.HouseholdIncome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOP10": .top10
            case "TOP10_25": .top1025
            case "TOP25_50": .top2550
            case "TOP5": .top5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .top10: "TOP10"
        case .top1025: "TOP10_25"
        case .top2550: "TOP25_50"
        case .top5: "TOP5"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.NetworkTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2G": ._2G
            case "3G": ._3G
            case "4G": ._4G
            case "5G": ._5G
            case "WIFI": .wifi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2G: "2G"
        case ._3G: "3G"
        case ._4G: "4G"
        case ._5G: "5G"
        case .wifi: "WIFI"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.OperatingSystems {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "IOS": .ios
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .ios: "IOS"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.SpcAudienceAge {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OVER_EIGHTEEN": .overEighteen
            case "OVER_TWENTY_FIVE": .overTwentyFive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .overEighteen: "OVER_EIGHTEEN"
        case .overTwentyFive: "OVER_TWENTY_FIVE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.SpendingPower {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var actionCategoryIds: [String]?
        public var actionPeriod: Int64?
        public var actionScene: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Actions.ActionScene?
        public var videoUserActions: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Actions.VideoUserActions]?

        public init(
            actionCategoryIds: [String]? = nil,
            actionPeriod: Int64? = nil,
            actionScene: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Actions.ActionScene? = nil,
            videoUserActions: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Actions.VideoUserActions]? = nil
        ) {
            self.actionCategoryIds = actionCategoryIds
            self.actionPeriod = actionPeriod
            self.actionScene = actionScene
            self.videoUserActions = videoUserActions
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec {
    public enum AgeGroups: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case age1317
        case age1824
        case age2534
        case age3544
        case age4554
        case age55100
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec {
    public enum AppTargetingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prospect
        case retargeting
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genderFemale
        case genderMale
        case genderUnlimited
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec {
    public enum HouseholdIncome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case top10
        case top1025
        case top2550
        case top5
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec {
    public enum NetworkTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2G
        case _3G
        case _4G
        case _5G
        case wifi
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec {
    public enum OperatingSystems: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec {
    public enum SpcAudienceAge: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case overEighteen
        case overTwentyFive
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec {
    public enum SpendingPower: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case high
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.VboWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEVEN_DAYS": .sevenDays
            case "ZERO_DAY": .zeroDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sevenDays: "SEVEN_DAYS"
        case .zeroDay: "ZERO_DAY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ViewAttributionWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FOURTEEN_DAYS": .fourteenDays
            case "OFF": .off
            case "ONE_DAY": .oneDay
            case "SEVEN_DAYS": .sevenDays
            case "TWENTY_EIGHT_DAYS": .twentyEightDays
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fourteenDays: "FOURTEEN_DAYS"
        case .off: "OFF"
        case .oneDay: "ONE_DAY"
        case .sevenDays: "SEVEN_DAYS"
        case .twentyEightDays: "TWENTY_EIGHT_DAYS"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ZaloIdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ZALO_OFFICIAL_ACCOUNT": .zaloOfficialAccount
            case "ZALO_PHONE_ACCOUNT": .zaloPhoneAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .zaloOfficialAccount: "ZALO_OFFICIAL_ACCOUNT"
        case .zaloPhoneAccount: "ZALO_PHONE_ACCOUNT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum AttributionEventCount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case every
        case once
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum BidType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bidTypeCustom
        case bidTypeMaxConversion
        case bidTypeNoBid
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum BillingEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cpa
        case cpc
        case cpm
        case cpv
        case gd
        case ocpm
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum BudgetMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case budgetModeDay
        case budgetModeDynamicDailyBudget
        case budgetModeInfinite
        case budgetModeTotal
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum ClickAttributionWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fourteenDays
        case off
        case oneDay
        case sevenDays
        case twentyEightDays
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum DeepBidType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeo
        case `default`
        case min
        case pacing
        case voHighestValue
        case voMin
        case voMinRoas
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum DeepFunnelEventSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crm
        case offline
        case pixel
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum DeepFunnelOptimizationEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case activePay
        case activeRegister
        case addBilling
        case addBookshelf
        case addPaymentInfo
        case addToWishlist
        case anchorClick
        case appletDeal
        case applicationApproval
        case appointmentDownloadButton
        case ascriptionPhone
        case authorization
        case bankcardInformation
        case boost
        case button
        case certificationInformation
        case clickCallDy
        case clickDownload
        case clickLandingPage
        case clickShopwinDow
        case clickWebsite
        case clueConfirm
        case clueHighIntention
        case clueInterflow
        case cluePaySucceed
        case commentAction
        case commodityClick
        case completeTutorial
        case consult
        case consultClue
        case consultEffective
        case conversionLeads
        case coupon
        case createGamerole
        case customerEffective
        case customizeProduct
        case deepPurchase
        case destinationVisit
        case dialback
        case dialbackConfirm
        case dialbackConnect
        case downloadButton
        case downloadDetail
        case downloadFinish
        case downloadStart
        case ecClickBuy
        case ecClickProduct
        case ecConfrimDeal
        case ecLiveCart
        case ecLiveClickProductAction
        case ecLiveCommentAction
        case ecLiveEnterAction
        case ecLiveFollowAction
        case ecLiveGiftAction
        case ecLiveNativeAction
        case ecLiveOrder
        case ecLiveRedirectToStoreAction
        case ecLiveSlidecartClickAction
        case ecSubmitOrder
        case effectiveCopy
        case engagedSession
        case engagedView
        case engagedViewFifteen
        case enterHomepage
        case feedLiveHomepage
        case findLocation
        case followAction
        case followLiveEnter
        case followVideoPlayFinish
        case form
        case formAnswer
        case formButton
        case formConnect
        case formDeep
        case formDetail
        case gameAddiction
        case highvalueClue
        case idcardInformation
        case impressionLevelAdRevenue
        case initiateOrder
        case installFinish
        case intentionClue
        case invalidClue
        case inAppAdClick
        case inAppAdImpr
        case inAppCart
        case inAppDetailUv
        case inAppOrder
        case inAppPay
        case inAppUv
        case landingPageView
        case launchApp
        case likeAction
        case linkAction
        case liveAppointment
        case liveCardClick
        case liveClickProductAction
        case liveCommentAction
        case liveEnterAction
        case liveFollowAction
        case liveGiftAction
        case liveHomepage
        case liveJoinGroup
        case liveNativeAction
        case liveRedirectToStoreAction
        case liveRoomAction
        case liveSlidecartClickAction
        case liveStayTime
        case liveSuccessorderAction
        case liveSucessorderPay
        case loan
        case loanApply
        case loanCompletion
        case loanCredit
        case locationAction
        case login
        case loginAction
        case longtermCustomer
        case lottery
        case ltRoi
        case mapSearch
        case message
        case messageAction
        case messageClick
        case messageClue
        case messageJoinGroup
        case messageSelfService
        case messageSend
        case multiple
        case multiNativeAction
        case nativeAction
        case navBar
        case newFollowAction
        case nextDayOpen
        case novelChapter
        case onWebAddToWishlist
        case onWebCart
        case onWebDetail
        case onWebOrder
        case onWebRegister
        case onWebSearch
        case onWebSubscribe
        case other
        case otoPay
        case otoStayTime
        case pageView
        case pageVisit
        case paidClue
        case payAction
        case personalInformation
        case phone
        case phoneButton
        case phoneConfirm
        case phoneConnect
        case phoneDetail
        case phoneEffective
        case preferredLead
        case premiumPayment
        case preLoanCredit
        case purchaseOfGoods
        case purchaseRoi
        case qq
        case rate
        case readingTime
        case redirect
        case redirectToShop
        case redirectToStore
        case registerAction
        case reservation
        case rss
        case salesLead
        case schedule
        case search
        case sevenDayOpen
        case shareAction
        case shopping
        case shoppingAction
        case shoppingCart
        case startTrial
        case stayTime
        case submitApplication
        case subscribe
        case successorderAction
        case successorderPay
        case ugEffectiveAction
        case ugEffectiveDeal
        case ugEffectiveShare
        case ugEffectiveSpeech
        case ugRoi
        case unlockAchievement
        case updateLevel
        case view
        case vote
        case xpath
        case otherValue(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum DeepFunnelOptimizationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum EngagedViewAttributionWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fourteenDays
        case off
        case oneDay
        case sevenDays
        case twentyEightDays
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bcAuthTt
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum MessagingAppType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imUrl
        case line
        case messenger
        case whatsapp
        case zalo
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum OperationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enable
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum OptimizationEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case activePay
        case activeRegister
        case addBilling
        case addBookshelf
        case addPaymentInfo
        case addToWishlist
        case anchorClick
        case appletDeal
        case applicationApproval
        case appointmentDownloadButton
        case ascriptionPhone
        case authorization
        case bankcardInformation
        case boost
        case button
        case certificationInformation
        case clickCallDy
        case clickDownload
        case clickLandingPage
        case clickShopwinDow
        case clickWebsite
        case clueConfirm
        case clueHighIntention
        case clueInterflow
        case cluePaySucceed
        case commentAction
        case commodityClick
        case completeTutorial
        case consult
        case consultClue
        case consultEffective
        case conversionLeads
        case coupon
        case createGamerole
        case customerEffective
        case customizeProduct
        case deepPurchase
        case destinationVisit
        case dialback
        case dialbackConfirm
        case dialbackConnect
        case downloadButton
        case downloadDetail
        case downloadFinish
        case downloadStart
        case ecClickBuy
        case ecClickProduct
        case ecConfrimDeal
        case ecLiveCart
        case ecLiveClickProductAction
        case ecLiveCommentAction
        case ecLiveEnterAction
        case ecLiveFollowAction
        case ecLiveGiftAction
        case ecLiveNativeAction
        case ecLiveOrder
        case ecLiveRedirectToStoreAction
        case ecLiveSlidecartClickAction
        case ecSubmitOrder
        case effectiveCopy
        case engagedSession
        case engagedView
        case engagedViewFifteen
        case enterHomepage
        case feedLiveHomepage
        case findLocation
        case followAction
        case followLiveEnter
        case followVideoPlayFinish
        case form
        case formAnswer
        case formButton
        case formConnect
        case formDeep
        case formDetail
        case gameAddiction
        case highvalueClue
        case idcardInformation
        case impressionLevelAdRevenue
        case initiateOrder
        case installFinish
        case intentionClue
        case invalidClue
        case inAppAdClick
        case inAppAdImpr
        case inAppCart
        case inAppDetailUv
        case inAppOrder
        case inAppPay
        case inAppUv
        case landingPageView
        case launchApp
        case likeAction
        case linkAction
        case liveAppointment
        case liveCardClick
        case liveClickProductAction
        case liveCommentAction
        case liveEnterAction
        case liveFollowAction
        case liveGiftAction
        case liveHomepage
        case liveJoinGroup
        case liveNativeAction
        case liveRedirectToStoreAction
        case liveRoomAction
        case liveSlidecartClickAction
        case liveStayTime
        case liveSuccessorderAction
        case liveSucessorderPay
        case loan
        case loanApply
        case loanCompletion
        case loanCredit
        case locationAction
        case login
        case loginAction
        case longtermCustomer
        case lottery
        case ltRoi
        case mapSearch
        case message
        case messageAction
        case messageClick
        case messageClue
        case messageJoinGroup
        case messageSelfService
        case messageSend
        case multiple
        case multiNativeAction
        case nativeAction
        case navBar
        case newFollowAction
        case nextDayOpen
        case novelChapter
        case onWebAddToWishlist
        case onWebCart
        case onWebDetail
        case onWebOrder
        case onWebRegister
        case onWebSearch
        case onWebSubscribe
        case other
        case otoPay
        case otoStayTime
        case pageView
        case pageVisit
        case paidClue
        case payAction
        case personalInformation
        case phone
        case phoneButton
        case phoneConfirm
        case phoneConnect
        case phoneDetail
        case phoneEffective
        case preferredLead
        case premiumPayment
        case preLoanCredit
        case purchaseOfGoods
        case purchaseRoi
        case qq
        case rate
        case readingTime
        case redirect
        case redirectToShop
        case redirectToStore
        case registerAction
        case reservation
        case rss
        case salesLead
        case schedule
        case search
        case sevenDayOpen
        case shareAction
        case shopping
        case shoppingAction
        case shoppingCart
        case startTrial
        case stayTime
        case submitApplication
        case subscribe
        case successorderAction
        case successorderPay
        case ugEffectiveAction
        case ugEffectiveDeal
        case ugEffectiveShare
        case ugEffectiveSpeech
        case ugRoi
        case unlockAchievement
        case updateLevel
        case view
        case vote
        case xpath
        case otherValue(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum OptimizationGoal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anchorClick
        case anchorClickPurchase
        case automatedValue
        case click
        case conversation
        case conversionLeads
        case convert
        case destinationVisit
        case engagedView
        case engagedViewFifteem
        case followers
        case install
        case inAppEvent
        case leadGeneration
        case message
        case mtLiveFollow
        case mtLiveRoom
        case mtLiveShopping
        case pageVisit
        case postEngagemnt
        case preferredLead
        case productClickInLive
        case profileViews
        case reach
        case show
        case trafficLandingPageView
        case value
        case videoView
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum PlacementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case placementTypeAutomatic
        case placementTypeNormal
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum Placements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case placementGlobalAppBundle
        case placementPangle
        case placementTiktok
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum ProductSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case catalog
        case showcase
        case store
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum PromotionTargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case externalWebsite
        case instantPage
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum PromotionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeoApk
        case appAndroid
        case appIos
        case leadGeneration
        case leadGenClickToCall
        case leadGenClickToSocialMediaAppMessage
        case leadGenClickToTtDirectMessage
        case liveShopping
        case miniApp
        case productShopping
        case tiktokShop
        case videoShopping
        case website
        case websiteOrDisplay
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum PromotionWebsiteType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tiktokNativePage
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduleFromNow
        case scheduleStartEnd
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum TargetingOptimizationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetingSpec: Hashable, Sendable, JSON.Coded {
        public var actions: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Actions]?
        public var ageGroups: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.AgeGroups]?
        public var appTargetingType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.AppTargetingType?
        public var audienceIds: [String]?
        public var blockedPangleAppIds: [String]?
        public var carrierIds: [String]?
        public var deviceModelIds: [String]?
        public var devicePriceRanges: [Int64]?
        public var excludedAudienceIds: [String]?
        public var excludedPangleAudiencePackageIds: [String]?
        public var gender: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Gender?
        public var householdIncome: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.HouseholdIncome]?
        public var includedPangleAudiencePackageIds: [String]?
        public var interestCategoryIds: [String]?
        public var interestKeywordIds: [String]?
        public var ispIds: [String]?
        public var languages: [String]?
        public var locationIds: [String]?
        public var minAndroidVersion: String?
        public var minIosVersion: String?
        public var networkTypes: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.NetworkTypes]?
        public var operatingSystems: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.OperatingSystems]?
        public var purchaseIntentionKeywordIds: [String]?
        public var savedAudienceId: String?
        public var smartAudienceEnabled: Bool?
        public var smartInterestBehaviorEnabled: Bool?
        public var spcAudienceAge: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.SpcAudienceAge?
        public var spendingPower: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.SpendingPower?
        public var zipcodeIds: [String]?

        public init(
            actions: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Actions]? = nil,
            ageGroups: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.AgeGroups]? = nil,
            appTargetingType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.AppTargetingType? = nil,
            audienceIds: [String]? = nil,
            blockedPangleAppIds: [String]? = nil,
            carrierIds: [String]? = nil,
            deviceModelIds: [String]? = nil,
            devicePriceRanges: [Int64]? = nil,
            excludedAudienceIds: [String]? = nil,
            excludedPangleAudiencePackageIds: [String]? = nil,
            gender: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.Gender? = nil,
            householdIncome: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.HouseholdIncome]? = nil,
            includedPangleAudiencePackageIds: [String]? = nil,
            interestCategoryIds: [String]? = nil,
            interestKeywordIds: [String]? = nil,
            ispIds: [String]? = nil,
            languages: [String]? = nil,
            locationIds: [String]? = nil,
            minAndroidVersion: String? = nil,
            minIosVersion: String? = nil,
            networkTypes: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.NetworkTypes]? = nil,
            operatingSystems: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.OperatingSystems]? = nil,
            purchaseIntentionKeywordIds: [String]? = nil,
            savedAudienceId: String? = nil,
            smartAudienceEnabled: Bool? = nil,
            smartInterestBehaviorEnabled: Bool? = nil,
            spcAudienceAge: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.SpcAudienceAge? = nil,
            spendingPower: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec.SpendingPower? = nil,
            zipcodeIds: [String]? = nil
        ) {
            self.actions = actions
            self.ageGroups = ageGroups
            self.appTargetingType = appTargetingType
            self.audienceIds = audienceIds
            self.blockedPangleAppIds = blockedPangleAppIds
            self.carrierIds = carrierIds
            self.deviceModelIds = deviceModelIds
            self.devicePriceRanges = devicePriceRanges
            self.excludedAudienceIds = excludedAudienceIds
            self.excludedPangleAudiencePackageIds = excludedPangleAudiencePackageIds
            self.gender = gender
            self.householdIncome = householdIncome
            self.includedPangleAudiencePackageIds = includedPangleAudiencePackageIds
            self.interestCategoryIds = interestCategoryIds
            self.interestKeywordIds = interestKeywordIds
            self.ispIds = ispIds
            self.languages = languages
            self.locationIds = locationIds
            self.minAndroidVersion = minAndroidVersion
            self.minIosVersion = minIosVersion
            self.networkTypes = networkTypes
            self.operatingSystems = operatingSystems
            self.purchaseIntentionKeywordIds = purchaseIntentionKeywordIds
            self.savedAudienceId = savedAudienceId
            self.smartAudienceEnabled = smartAudienceEnabled
            self.smartInterestBehaviorEnabled = smartInterestBehaviorEnabled
            self.spcAudienceAge = spcAudienceAge
            self.spendingPower = spendingPower
            self.zipcodeIds = zipcodeIds
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum VboWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sevenDays
        case zeroDay
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum ViewAttributionWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fourteenDays
        case off
        case oneDay
        case sevenDays
        case twentyEightDays
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create {
    public enum ZaloIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zaloOfficialAccount
        case zaloPhoneAccount
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var adgroupId: JSON?
        public var adgroupName: JSON?
        public var advertiserId: JSON?
        public var appId: JSON?
        public var attributionEventCount: JSON?
        public var bidPrice: JSON?
        public var bidType: JSON?
        public var billingEvent: JSON?
        public var budget: JSON?
        public var budgetMode: JSON?
        public var campaignId: JSON?
        public var campaignName: JSON?
        public var catalogAuthorizedBcId: JSON?
        public var catalogId: JSON?
        public var clickAttributionWindow: JSON?
        public var commentDisabled: JSON?
        public var conversionBidPrice: JSON?
        public var createTime: JSON?
        public var customConversionId: JSON?
        public var dayparting: JSON?
        public var deepBidType: JSON?
        public var deepCpabid: JSON?
        public var deepFunnelEventSource: JSON?
        public var deepFunnelEventSourceId: JSON?
        public var deepFunnelOptimizationEvent: JSON?
        public var deepFunnelOptimizationStatus: JSON?
        public var engagedViewAttributionWindow: JSON?
        public var identityAuthorizedBcId: JSON?
        public var identityId: JSON?
        public var identityType: JSON?
        public var incentiveOfferType: JSON?
        public var messageEventSetId: JSON?
        public var messagingAppAccountId: JSON?
        public var messagingAppType: JSON?
        public var minBudget: JSON?
        public var modifyTime: JSON?
        public var moviePremiereDate: JSON?
        public var operationStatus: JSON?
        public var optimizationEvent: JSON?
        public var optimizationGoal: JSON?
        public var pacing: JSON?
        public var phoneInfo: JSON?
        public var pixelId: JSON?
        public var placementType: JSON?
        public var placements: JSON?
        public var productSetId: JSON?
        public var productSource: JSON?
        public var promotionTargetType: JSON?
        public var promotionType: JSON?
        public var promotionWebsiteType: JSON?
        public var roasBid: JSON?
        public var scheduleEndTime: JSON?
        public var scheduleStartTime: JSON?
        public var scheduleType: JSON?
        public var scheduledBudget: JSON?
        public var searchResultEnabled: JSON?
        public var secondaryOptimizationEvent: JSON?
        public var secondaryStatus: JSON?
        public var shareDisabled: JSON?
        public var skipLearningPhase: JSON?
        public var suggestionAudienceEnabled: JSON?
        public var targetingOptimizationMode: JSON?
        public var targetingSpec: JSON?
        public var vboWindow: JSON?
        public var videoDownloadDisabled: JSON?
        public var viewAttributionWindow: JSON?
        public var zaloIdType: JSON?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            adgroupId: JSON? = nil,
            adgroupName: JSON? = nil,
            advertiserId: JSON? = nil,
            appId: JSON? = nil,
            attributionEventCount: JSON? = nil,
            bidPrice: JSON? = nil,
            bidType: JSON? = nil,
            billingEvent: JSON? = nil,
            budget: JSON? = nil,
            budgetMode: JSON? = nil,
            campaignId: JSON? = nil,
            campaignName: JSON? = nil,
            catalogAuthorizedBcId: JSON? = nil,
            catalogId: JSON? = nil,
            clickAttributionWindow: JSON? = nil,
            commentDisabled: JSON? = nil,
            conversionBidPrice: JSON? = nil,
            createTime: JSON? = nil,
            customConversionId: JSON? = nil,
            dayparting: JSON? = nil,
            deepBidType: JSON? = nil,
            deepCpabid: JSON? = nil,
            deepFunnelEventSource: JSON? = nil,
            deepFunnelEventSourceId: JSON? = nil,
            deepFunnelOptimizationEvent: JSON? = nil,
            deepFunnelOptimizationStatus: JSON? = nil,
            engagedViewAttributionWindow: JSON? = nil,
            identityAuthorizedBcId: JSON? = nil,
            identityId: JSON? = nil,
            identityType: JSON? = nil,
            incentiveOfferType: JSON? = nil,
            messageEventSetId: JSON? = nil,
            messagingAppAccountId: JSON? = nil,
            messagingAppType: JSON? = nil,
            minBudget: JSON? = nil,
            modifyTime: JSON? = nil,
            moviePremiereDate: JSON? = nil,
            operationStatus: JSON? = nil,
            optimizationEvent: JSON? = nil,
            optimizationGoal: JSON? = nil,
            pacing: JSON? = nil,
            phoneInfo: JSON? = nil,
            pixelId: JSON? = nil,
            placementType: JSON? = nil,
            placements: JSON? = nil,
            productSetId: JSON? = nil,
            productSource: JSON? = nil,
            promotionTargetType: JSON? = nil,
            promotionType: JSON? = nil,
            promotionWebsiteType: JSON? = nil,
            roasBid: JSON? = nil,
            scheduleEndTime: JSON? = nil,
            scheduleStartTime: JSON? = nil,
            scheduleType: JSON? = nil,
            scheduledBudget: JSON? = nil,
            searchResultEnabled: JSON? = nil,
            secondaryOptimizationEvent: JSON? = nil,
            secondaryStatus: JSON? = nil,
            shareDisabled: JSON? = nil,
            skipLearningPhase: JSON? = nil,
            suggestionAudienceEnabled: JSON? = nil,
            targetingOptimizationMode: JSON? = nil,
            targetingSpec: JSON? = nil,
            vboWindow: JSON? = nil,
            videoDownloadDisabled: JSON? = nil,
            viewAttributionWindow: JSON? = nil,
            zaloIdType: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.adgroupId = adgroupId
            self.adgroupName = adgroupName
            self.advertiserId = advertiserId
            self.appId = appId
            self.attributionEventCount = attributionEventCount
            self.bidPrice = bidPrice
            self.bidType = bidType
            self.billingEvent = billingEvent
            self.budget = budget
            self.budgetMode = budgetMode
            self.campaignId = campaignId
            self.campaignName = campaignName
            self.catalogAuthorizedBcId = catalogAuthorizedBcId
            self.catalogId = catalogId
            self.clickAttributionWindow = clickAttributionWindow
            self.commentDisabled = commentDisabled
            self.conversionBidPrice = conversionBidPrice
            self.createTime = createTime
            self.customConversionId = customConversionId
            self.dayparting = dayparting
            self.deepBidType = deepBidType
            self.deepCpabid = deepCpabid
            self.deepFunnelEventSource = deepFunnelEventSource
            self.deepFunnelEventSourceId = deepFunnelEventSourceId
            self.deepFunnelOptimizationEvent = deepFunnelOptimizationEvent
            self.deepFunnelOptimizationStatus = deepFunnelOptimizationStatus
            self.engagedViewAttributionWindow = engagedViewAttributionWindow
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityId = identityId
            self.identityType = identityType
            self.incentiveOfferType = incentiveOfferType
            self.messageEventSetId = messageEventSetId
            self.messagingAppAccountId = messagingAppAccountId
            self.messagingAppType = messagingAppType
            self.minBudget = minBudget
            self.modifyTime = modifyTime
            self.moviePremiereDate = moviePremiereDate
            self.operationStatus = operationStatus
            self.optimizationEvent = optimizationEvent
            self.optimizationGoal = optimizationGoal
            self.pacing = pacing
            self.phoneInfo = phoneInfo
            self.pixelId = pixelId
            self.placementType = placementType
            self.placements = placements
            self.productSetId = productSetId
            self.productSource = productSource
            self.promotionTargetType = promotionTargetType
            self.promotionType = promotionType
            self.promotionWebsiteType = promotionWebsiteType
            self.roasBid = roasBid
            self.scheduleEndTime = scheduleEndTime
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.scheduledBudget = scheduledBudget
            self.searchResultEnabled = searchResultEnabled
            self.secondaryOptimizationEvent = secondaryOptimizationEvent
            self.secondaryStatus = secondaryStatus
            self.shareDisabled = shareDisabled
            self.skipLearningPhase = skipLearningPhase
            self.suggestionAudienceEnabled = suggestionAudienceEnabled
            self.targetingOptimizationMode = targetingOptimizationMode
            self.targetingSpec = targetingSpec
            self.vboWindow = vboWindow
            self.videoDownloadDisabled = videoDownloadDisabled
            self.viewAttributionWindow = viewAttributionWindow
            self.zaloIdType = zaloIdType
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.ObjectiveType {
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.OptimizationGoal {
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.PrimaryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATUS_ALL": .statusAll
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.PromotionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP": .app
            case "INSTANT_FORM": .instantForm
            case "LEAD_GEN_CLICK_TO_CALL": .leadGenClickToCall
            case "LEAD_GEN_CLICK_TO_SOCIAL_MEDIA_APP_MESSAGE": .leadGenClickToSocialMediaAppMessage
            case "LEAD_GEN_CLICK_TO_TT_DIRECT_MESSAGE": .leadGenClickToTtDirectMessage
            case "OTHERS": .others
            case "WEBSITE": .website
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "APP"
        case .instantForm: "INSTANT_FORM"
        case .leadGenClickToCall: "LEAD_GEN_CLICK_TO_CALL"
        case .leadGenClickToSocialMediaAppMessage: "LEAD_GEN_CLICK_TO_SOCIAL_MEDIA_APP_MESSAGE"
        case .leadGenClickToTtDirectMessage: "LEAD_GEN_CLICK_TO_TT_DIRECT_MESSAGE"
        case .others: "OTHERS"
        case .website: "WEBSITE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.SecondaryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADGROUP_STATUS_ADVERTISER_AUDIT": .adgroupStatusAdvertiserAudit
            case "ADGROUP_STATUS_ADVERTISER_AUDIT_DENY": .adgroupStatusAdvertiserAuditDeny
            case "ADGROUP_STATUS_ALL": .adgroupStatusAll
            case "ADGROUP_STATUS_AUDIT": .adgroupStatusAudit
            case "ADGROUP_STATUS_AUDIT_DENY": .adgroupStatusAuditDeny
            case "ADGROUP_STATUS_BALANCE_EXCEED": .adgroupStatusBalanceExceed
            case "ADGROUP_STATUS_BUDGET_EXCEED": .adgroupStatusBudgetExceed
            case "ADGROUP_STATUS_CAMPAIGN_DELETE": .adgroupStatusCampaignDelete
            case "ADGROUP_STATUS_CAMPAIGN_DISABLE": .adgroupStatusCampaignDisable
            case "ADGROUP_STATUS_CAMPAIGN_EXCEED": .adgroupStatusCampaignExceed
            case "ADGROUP_STATUS_CREATE": .adgroupStatusCreate
            case "ADGROUP_STATUS_DELETE": .adgroupStatusDelete
            case "ADGROUP_STATUS_DELIVERY_OK": .adgroupStatusDeliveryOk
            case "ADGROUP_STATUS_DISABLE": .adgroupStatusDisable
            case "ADGROUP_STATUS_FROZEN": .adgroupStatusFrozen
            case "ADGROUP_STATUS_IDENTITY_USED_BY_GMV_MAX_AD": .adgroupStatusIdentityUsedByGmvMaxAd
            case "ADGROUP_STATUS_INDUSTRY_QUALIFICATION_DENY": .adgroupStatusIndustryQualificationDeny
            case "ADGROUP_STATUS_INDUSTRY_QUALIFICATION_EXPIRED": .adgroupStatusIndustryQualificationExpired
            case "ADGROUP_STATUS_INDUSTRY_QUALIFICATION_MISSING": .adgroupStatusIndustryQualificationMissing
            case "ADGROUP_STATUS_LIVE_NOT_START": .adgroupStatusLiveNotStart
            case "ADGROUP_STATUS_NOT_DELETE": .adgroupStatusNotDelete
            case "ADGROUP_STATUS_NOT_START": .adgroupStatusNotStart
            case "ADGROUP_STATUS_PARTIAL_AUDIT_DELIVERY_OK": .adgroupStatusPartialAuditDeliveryOk
            case "ADGROUP_STATUS_PARTIAL_AUDIT_NO_DELIVERY": .adgroupStatusPartialAuditNoDelivery
            case "ADGROUP_STATUS_PIXEL_UNBIND": .adgroupStatusPixelUnbind
            case "ADGROUP_STATUS_PROMOTE_AD_NOT_APPROVED": .adgroupStatusPromoteAdNotApproved
            case "ADGROUP_STATUS_PROMOTE_WITHDRAW_ORDER": .adgroupStatusPromoteWithdrawOrder
            case "ADGROUP_STATUS_REAUDIT": .adgroupStatusReaudit
            case "ADGROUP_STATUS_RF_ADGROUP_INVALID": .adgroupStatusRfAdgroupInvalid
            case "ADGROUP_STATUS_RF_AD_AUDIT_DENY": .adgroupStatusRfAdAuditDeny
            case "ADGROUP_STATUS_RF_BOOKING": .adgroupStatusRfBooking
            case "ADGROUP_STATUS_RF_CLOSED_OTHERS": .adgroupStatusRfClosedOthers
            case "ADGROUP_STATUS_RF_DEDUCTION_FAILED": .adgroupStatusRfDeductionFailed
            case "ADGROUP_STATUS_RF_NO_DELIVERY_CREATIVE": .adgroupStatusRfNoDeliveryCreative
            case "ADGROUP_STATUS_RF_NO_VALID_CREATIVE": .adgroupStatusRfNoValidCreative
            case "ADGROUP_STATUS_RF_SCHEDULE": .adgroupStatusRfSchedule
            case "ADGROUP_STATUS_RF_SHORT_BALANCE": .adgroupStatusRfShortBalance
            case "ADGROUP_STATUS_RF_TERMINATE": .adgroupStatusRfTerminate
            case "ADGROUP_STATUS_RF_TIME_DONE": .adgroupStatusRfTimeDone
            case "ADGROUP_STATUS_RF_WITHDRAW_ORDER": .adgroupStatusRfWithdrawOrder
            case "ADGROUP_STATUS_SEARCH_KEYWORDS_IN_REVIEW": .adgroupStatusSearchKeywordsInReview
            case "ADGROUP_STATUS_SEARCH_KEYWORDS_NOT_AVAILABLE": .adgroupStatusSearchKeywordsNotAvailable
            case "ADGROUP_STATUS_SEARCH_KEYWORDS_PARTIAL_APPROVED": .adgroupStatusSearchKeywordsPartialApproved
            case "ADGROUP_STATUS_SHADOW_ADGROUP_REAUDIT": .adgroupStatusShadowAdgroupReaudit
            case "ADGROUP_STATUS_TIME_DONE": .adgroupStatusTimeDone
            case "ADVERTISER_ACCOUNT_INVALID": .advertiserAccountInvalid
            case "ADVERTISER_ACCOUNT_PUNISH": .advertiserAccountPunish
            case "ADVERTISER_CONTRACT_PENDING": .advertiserContractPending
            case "STATUS_DELETE": .statusDelete
            case "STATUS_DELIVERY_OK": .statusDeliveryOk
            case "STATUS_DISABLE": .statusDisable
            case "STATUS_FROZEN": .statusFrozen
            case "STATUS_NOT_DELIVERY": .statusNotDelivery
            case "STATUS_RF_CLOSED": .statusRfClosed
            case "STATUS_TIME_DONE": .statusTimeDone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adgroupStatusAdvertiserAudit: "ADGROUP_STATUS_ADVERTISER_AUDIT"
        case .adgroupStatusAdvertiserAuditDeny: "ADGROUP_STATUS_ADVERTISER_AUDIT_DENY"
        case .adgroupStatusAll: "ADGROUP_STATUS_ALL"
        case .adgroupStatusAudit: "ADGROUP_STATUS_AUDIT"
        case .adgroupStatusAuditDeny: "ADGROUP_STATUS_AUDIT_DENY"
        case .adgroupStatusBalanceExceed: "ADGROUP_STATUS_BALANCE_EXCEED"
        case .adgroupStatusBudgetExceed: "ADGROUP_STATUS_BUDGET_EXCEED"
        case .adgroupStatusCampaignDelete: "ADGROUP_STATUS_CAMPAIGN_DELETE"
        case .adgroupStatusCampaignDisable: "ADGROUP_STATUS_CAMPAIGN_DISABLE"
        case .adgroupStatusCampaignExceed: "ADGROUP_STATUS_CAMPAIGN_EXCEED"
        case .adgroupStatusCreate: "ADGROUP_STATUS_CREATE"
        case .adgroupStatusDelete: "ADGROUP_STATUS_DELETE"
        case .adgroupStatusDeliveryOk: "ADGROUP_STATUS_DELIVERY_OK"
        case .adgroupStatusDisable: "ADGROUP_STATUS_DISABLE"
        case .adgroupStatusFrozen: "ADGROUP_STATUS_FROZEN"
        case .adgroupStatusIdentityUsedByGmvMaxAd: "ADGROUP_STATUS_IDENTITY_USED_BY_GMV_MAX_AD"
        case .adgroupStatusIndustryQualificationDeny: "ADGROUP_STATUS_INDUSTRY_QUALIFICATION_DENY"
        case .adgroupStatusIndustryQualificationExpired: "ADGROUP_STATUS_INDUSTRY_QUALIFICATION_EXPIRED"
        case .adgroupStatusIndustryQualificationMissing: "ADGROUP_STATUS_INDUSTRY_QUALIFICATION_MISSING"
        case .adgroupStatusLiveNotStart: "ADGROUP_STATUS_LIVE_NOT_START"
        case .adgroupStatusNotDelete: "ADGROUP_STATUS_NOT_DELETE"
        case .adgroupStatusNotStart: "ADGROUP_STATUS_NOT_START"
        case .adgroupStatusPartialAuditDeliveryOk: "ADGROUP_STATUS_PARTIAL_AUDIT_DELIVERY_OK"
        case .adgroupStatusPartialAuditNoDelivery: "ADGROUP_STATUS_PARTIAL_AUDIT_NO_DELIVERY"
        case .adgroupStatusPixelUnbind: "ADGROUP_STATUS_PIXEL_UNBIND"
        case .adgroupStatusPromoteAdNotApproved: "ADGROUP_STATUS_PROMOTE_AD_NOT_APPROVED"
        case .adgroupStatusPromoteWithdrawOrder: "ADGROUP_STATUS_PROMOTE_WITHDRAW_ORDER"
        case .adgroupStatusReaudit: "ADGROUP_STATUS_REAUDIT"
        case .adgroupStatusRfAdgroupInvalid: "ADGROUP_STATUS_RF_ADGROUP_INVALID"
        case .adgroupStatusRfAdAuditDeny: "ADGROUP_STATUS_RF_AD_AUDIT_DENY"
        case .adgroupStatusRfBooking: "ADGROUP_STATUS_RF_BOOKING"
        case .adgroupStatusRfClosedOthers: "ADGROUP_STATUS_RF_CLOSED_OTHERS"
        case .adgroupStatusRfDeductionFailed: "ADGROUP_STATUS_RF_DEDUCTION_FAILED"
        case .adgroupStatusRfNoDeliveryCreative: "ADGROUP_STATUS_RF_NO_DELIVERY_CREATIVE"
        case .adgroupStatusRfNoValidCreative: "ADGROUP_STATUS_RF_NO_VALID_CREATIVE"
        case .adgroupStatusRfSchedule: "ADGROUP_STATUS_RF_SCHEDULE"
        case .adgroupStatusRfShortBalance: "ADGROUP_STATUS_RF_SHORT_BALANCE"
        case .adgroupStatusRfTerminate: "ADGROUP_STATUS_RF_TERMINATE"
        case .adgroupStatusRfTimeDone: "ADGROUP_STATUS_RF_TIME_DONE"
        case .adgroupStatusRfWithdrawOrder: "ADGROUP_STATUS_RF_WITHDRAW_ORDER"
        case .adgroupStatusSearchKeywordsInReview: "ADGROUP_STATUS_SEARCH_KEYWORDS_IN_REVIEW"
        case .adgroupStatusSearchKeywordsNotAvailable: "ADGROUP_STATUS_SEARCH_KEYWORDS_NOT_AVAILABLE"
        case .adgroupStatusSearchKeywordsPartialApproved: "ADGROUP_STATUS_SEARCH_KEYWORDS_PARTIAL_APPROVED"
        case .adgroupStatusShadowAdgroupReaudit: "ADGROUP_STATUS_SHADOW_ADGROUP_REAUDIT"
        case .adgroupStatusTimeDone: "ADGROUP_STATUS_TIME_DONE"
        case .advertiserAccountInvalid: "ADVERTISER_ACCOUNT_INVALID"
        case .advertiserAccountPunish: "ADVERTISER_ACCOUNT_PUNISH"
        case .advertiserContractPending: "ADVERTISER_CONTRACT_PENDING"
        case .statusDelete: "STATUS_DELETE"
        case .statusDeliveryOk: "STATUS_DELIVERY_OK"
        case .statusDisable: "STATUS_DISABLE"
        case .statusFrozen: "STATUS_FROZEN"
        case .statusNotDelivery: "STATUS_NOT_DELIVERY"
        case .statusRfClosed: "STATUS_RF_CLOSED"
        case .statusTimeDone: "STATUS_TIME_DONE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering {
    public enum ObjectiveType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appPromotion
        case leadGeneration
        case webConversions
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering {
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering {
    public enum PrimaryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case statusAll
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering {
    public enum PromotionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case instantForm
        case leadGenClickToCall
        case leadGenClickToSocialMediaAppMessage
        case leadGenClickToTtDirectMessage
        case others
        case website
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering {
    public enum SecondaryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adgroupStatusAdvertiserAudit
        case adgroupStatusAdvertiserAuditDeny
        case adgroupStatusAll
        case adgroupStatusAudit
        case adgroupStatusAuditDeny
        case adgroupStatusBalanceExceed
        case adgroupStatusBudgetExceed
        case adgroupStatusCampaignDelete
        case adgroupStatusCampaignDisable
        case adgroupStatusCampaignExceed
        case adgroupStatusCreate
        case adgroupStatusDelete
        case adgroupStatusDeliveryOk
        case adgroupStatusDisable
        case adgroupStatusFrozen
        case adgroupStatusIdentityUsedByGmvMaxAd
        case adgroupStatusIndustryQualificationDeny
        case adgroupStatusIndustryQualificationExpired
        case adgroupStatusIndustryQualificationMissing
        case adgroupStatusLiveNotStart
        case adgroupStatusNotDelete
        case adgroupStatusNotStart
        case adgroupStatusPartialAuditDeliveryOk
        case adgroupStatusPartialAuditNoDelivery
        case adgroupStatusPixelUnbind
        case adgroupStatusPromoteAdNotApproved
        case adgroupStatusPromoteWithdrawOrder
        case adgroupStatusReaudit
        case adgroupStatusRfAdgroupInvalid
        case adgroupStatusRfAdAuditDeny
        case adgroupStatusRfBooking
        case adgroupStatusRfClosedOthers
        case adgroupStatusRfDeductionFailed
        case adgroupStatusRfNoDeliveryCreative
        case adgroupStatusRfNoValidCreative
        case adgroupStatusRfSchedule
        case adgroupStatusRfShortBalance
        case adgroupStatusRfTerminate
        case adgroupStatusRfTimeDone
        case adgroupStatusRfWithdrawOrder
        case adgroupStatusSearchKeywordsInReview
        case adgroupStatusSearchKeywordsNotAvailable
        case adgroupStatusSearchKeywordsPartialApproved
        case adgroupStatusShadowAdgroupReaudit
        case adgroupStatusTimeDone
        case advertiserAccountInvalid
        case advertiserAccountPunish
        case advertiserContractPending
        case statusDelete
        case statusDeliveryOk
        case statusDisable
        case statusFrozen
        case statusNotDelivery
        case statusRfClosed
        case statusTimeDone
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var adgroupIds: [String]?
        public var adgroupName: String?
        public var campaignIds: [String]?
        public var creationFilterEndTime: String?
        public var creationFilterStartTime: String?
        public var objectiveType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.ObjectiveType?
        public var optimizationGoal: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.OptimizationGoal?
        public var primaryStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.PrimaryStatus?
        public var promotionType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.PromotionType?
        public var secondaryStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.SecondaryStatus?

        public init(
            adgroupIds: [String]? = nil,
            adgroupName: String? = nil,
            campaignIds: [String]? = nil,
            creationFilterEndTime: String? = nil,
            creationFilterStartTime: String? = nil,
            objectiveType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.ObjectiveType? = nil,
            optimizationGoal: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.OptimizationGoal? = nil,
            primaryStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.PrimaryStatus? = nil,
            promotionType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.PromotionType? = nil,
            secondaryStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering.SecondaryStatus? = nil
        ) {
            self.adgroupIds = adgroupIds
            self.adgroupName = adgroupName
            self.campaignIds = campaignIds
            self.creationFilterEndTime = creationFilterEndTime
            self.creationFilterStartTime = creationFilterStartTime
            self.objectiveType = objectiveType
            self.optimizationGoal = optimizationGoal
            self.primaryStatus = primaryStatus
            self.promotionType = promotionType
            self.secondaryStatus = secondaryStatus
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Get {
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.Pacing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PACING_MODE_FAST": .pacingModeFast
            case "PACING_MODE_SMOOTH": .pacingModeSmooth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pacingModeFast: "PACING_MODE_FAST"
        case .pacingModeSmooth: "PACING_MODE_SMOOTH"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.ScheduleType {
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

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingOptimizationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTOMATIC": .automatic
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "AUTOMATIC"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Actions.ActionScene {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATOR_RELATED": .creatorRelated
            case "HASHTAG_RELATED": .hashtagRelated
            case "VIDEO_RELATED": .videoRelated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creatorRelated: "CREATOR_RELATED"
        case .hashtagRelated: "HASHTAG_RELATED"
        case .videoRelated: "VIDEO_RELATED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Actions.VideoUserActions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMENTED": .commented
            case "FOLLOWING": .following
            case "LIKED": .liked
            case "SHARED": .shared
            case "VIEW_HASHTAG": .viewHashtag
            case "VIEW_HOMEPAGE": .viewHomepage
            case "WATCHED_TO_END": .watchedToEnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commented: "COMMENTED"
        case .following: "FOLLOWING"
        case .liked: "LIKED"
        case .shared: "SHARED"
        case .viewHashtag: "VIEW_HASHTAG"
        case .viewHomepage: "VIEW_HOMEPAGE"
        case .watchedToEnd: "WATCHED_TO_END"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Actions {
    public enum ActionScene: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creatorRelated
        case hashtagRelated
        case videoRelated
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Actions {
    public enum VideoUserActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commented
        case following
        case liked
        case shared
        case viewHashtag
        case viewHomepage
        case watchedToEnd
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.AgeGroups {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AGE_13_17": .age1317
            case "AGE_18_24": .age1824
            case "AGE_25_34": .age2534
            case "AGE_35_44": .age3544
            case "AGE_45_54": .age4554
            case "AGE_55_100": .age55100
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .age1317: "AGE_13_17"
        case .age1824: "AGE_18_24"
        case .age2534: "AGE_25_34"
        case .age3544: "AGE_35_44"
        case .age4554: "AGE_45_54"
        case .age55100: "AGE_55_100"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Gender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENDER_FEMALE": .genderFemale
            case "GENDER_MALE": .genderMale
            case "GENDER_UNLIMITED": .genderUnlimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .genderFemale: "GENDER_FEMALE"
        case .genderMale: "GENDER_MALE"
        case .genderUnlimited: "GENDER_UNLIMITED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.HouseholdIncome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOP10": .top10
            case "TOP10_25": .top1025
            case "TOP25_50": .top2550
            case "TOP5": .top5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .top10: "TOP10"
        case .top1025: "TOP10_25"
        case .top2550: "TOP25_50"
        case .top5: "TOP5"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.NetworkTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2G": ._2G
            case "3G": ._3G
            case "4G": ._4G
            case "5G": ._5G
            case "WIFI": .wifi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2G: "2G"
        case ._3G: "3G"
        case ._4G: "4G"
        case ._5G: "5G"
        case .wifi: "WIFI"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.OperatingSystems {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "IOS": .ios
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .ios: "IOS"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.SpcAudienceAge {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OVER_EIGHTEEN": .overEighteen
            case "OVER_TWENTY_FIVE": .overTwentyFive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .overEighteen: "OVER_EIGHTEEN"
        case .overTwentyFive: "OVER_TWENTY_FIVE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.SpendingPower {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var actionCategoryIds: [String]?
        public var actionPeriod: Int64?
        public var actionScene: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Actions.ActionScene?
        public var videoUserActions: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Actions.VideoUserActions]?

        public init(
            actionCategoryIds: [String]? = nil,
            actionPeriod: Int64? = nil,
            actionScene: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Actions.ActionScene? = nil,
            videoUserActions: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Actions.VideoUserActions]? = nil
        ) {
            self.actionCategoryIds = actionCategoryIds
            self.actionPeriod = actionPeriod
            self.actionScene = actionScene
            self.videoUserActions = videoUserActions
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec {
    public enum AgeGroups: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case age1317
        case age1824
        case age2534
        case age3544
        case age4554
        case age55100
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genderFemale
        case genderMale
        case genderUnlimited
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec {
    public enum HouseholdIncome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case top10
        case top1025
        case top2550
        case top5
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec {
    public enum NetworkTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2G
        case _3G
        case _4G
        case _5G
        case wifi
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec {
    public enum OperatingSystems: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec {
    public enum SpcAudienceAge: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case overEighteen
        case overTwentyFive
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec {
    public enum SpendingPower: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case high
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update {
    public enum Pacing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pacingModeFast
        case pacingModeSmooth
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduleFromNow
        case scheduleStartEnd
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update {
    public enum TargetingOptimizationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetingSpec: Hashable, Sendable, JSON.Coded {
        public var actions: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Actions]?
        public var ageGroups: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.AgeGroups]?
        public var audienceIds: [String]?
        public var blockedPangleAppIds: [String]?
        public var carrierIds: [String]?
        public var deviceModelIds: [String]?
        public var devicePriceRanges: [Int64]?
        public var excludedAudienceIds: [String]?
        public var excludedPangleAudiencePackageIds: [String]?
        public var gender: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Gender?
        public var householdIncome: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.HouseholdIncome]?
        public var includedPangleAudiencePackageIds: [String]?
        public var interestCategoryIds: [String]?
        public var interestKeywordIds: [String]?
        public var ispIds: [String]?
        public var languages: [String]?
        public var locationIds: [String]?
        public var minAndroidVersion: String?
        public var minIosVersion: String?
        public var networkTypes: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.NetworkTypes]?
        public var operatingSystems: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.OperatingSystems]?
        public var purchaseIntentionKeywordIds: [String]?
        public var savedAudienceId: String?
        public var smartAudienceEnabled: Bool?
        public var smartInterestBehaviorEnabled: Bool?
        public var spcAudienceAge: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.SpcAudienceAge?
        public var spendingPower: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.SpendingPower?
        public var zipcodeIds: [String]?

        public init(
            actions: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Actions]? = nil,
            ageGroups: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.AgeGroups]? = nil,
            audienceIds: [String]? = nil,
            blockedPangleAppIds: [String]? = nil,
            carrierIds: [String]? = nil,
            deviceModelIds: [String]? = nil,
            devicePriceRanges: [Int64]? = nil,
            excludedAudienceIds: [String]? = nil,
            excludedPangleAudiencePackageIds: [String]? = nil,
            gender: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.Gender? = nil,
            householdIncome: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.HouseholdIncome]? = nil,
            includedPangleAudiencePackageIds: [String]? = nil,
            interestCategoryIds: [String]? = nil,
            interestKeywordIds: [String]? = nil,
            ispIds: [String]? = nil,
            languages: [String]? = nil,
            locationIds: [String]? = nil,
            minAndroidVersion: String? = nil,
            minIosVersion: String? = nil,
            networkTypes: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.NetworkTypes]? = nil,
            operatingSystems: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.OperatingSystems]? = nil,
            purchaseIntentionKeywordIds: [String]? = nil,
            savedAudienceId: String? = nil,
            smartAudienceEnabled: Bool? = nil,
            smartInterestBehaviorEnabled: Bool? = nil,
            spcAudienceAge: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.SpcAudienceAge? = nil,
            spendingPower: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec.SpendingPower? = nil,
            zipcodeIds: [String]? = nil
        ) {
            self.actions = actions
            self.ageGroups = ageGroups
            self.audienceIds = audienceIds
            self.blockedPangleAppIds = blockedPangleAppIds
            self.carrierIds = carrierIds
            self.deviceModelIds = deviceModelIds
            self.devicePriceRanges = devicePriceRanges
            self.excludedAudienceIds = excludedAudienceIds
            self.excludedPangleAudiencePackageIds = excludedPangleAudiencePackageIds
            self.gender = gender
            self.householdIncome = householdIncome
            self.includedPangleAudiencePackageIds = includedPangleAudiencePackageIds
            self.interestCategoryIds = interestCategoryIds
            self.interestKeywordIds = interestKeywordIds
            self.ispIds = ispIds
            self.languages = languages
            self.locationIds = locationIds
            self.minAndroidVersion = minAndroidVersion
            self.minIosVersion = minIosVersion
            self.networkTypes = networkTypes
            self.operatingSystems = operatingSystems
            self.purchaseIntentionKeywordIds = purchaseIntentionKeywordIds
            self.savedAudienceId = savedAudienceId
            self.smartAudienceEnabled = smartAudienceEnabled
            self.smartInterestBehaviorEnabled = smartInterestBehaviorEnabled
            self.spcAudienceAge = spcAudienceAge
            self.spendingPower = spendingPower
            self.zipcodeIds = zipcodeIds
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var adgroupId: JSON?
        public var adgroupName: JSON?
        public var advertiserId: JSON?
        public var appId: JSON?
        public var attributionEventCount: JSON?
        public var bidPrice: JSON?
        public var bidType: JSON?
        public var billingEvent: JSON?
        public var budget: JSON?
        public var budgetMode: JSON?
        public var campaignId: JSON?
        public var campaignName: JSON?
        public var catalogAuthorizedBcId: JSON?
        public var catalogId: JSON?
        public var clickAttributionWindow: JSON?
        public var commentDisabled: JSON?
        public var conversionBidPrice: JSON?
        public var createTime: JSON?
        public var customConversionId: JSON?
        public var dayparting: JSON?
        public var deepBidType: JSON?
        public var deepCpabid: JSON?
        public var deepFunnelEventSource: JSON?
        public var deepFunnelEventSourceId: JSON?
        public var deepFunnelOptimizationEvent: JSON?
        public var deepFunnelOptimizationStatus: JSON?
        public var engagedViewAttributionWindow: JSON?
        public var identityAuthorizedBcId: JSON?
        public var identityId: JSON?
        public var identityType: JSON?
        public var incentiveOfferType: JSON?
        public var messageEventSetId: JSON?
        public var messagingAppAccountId: JSON?
        public var messagingAppType: JSON?
        public var minBudget: JSON?
        public var modifyTime: JSON?
        public var moviePremiereDate: JSON?
        public var operationStatus: JSON?
        public var optimizationEvent: JSON?
        public var optimizationGoal: JSON?
        public var pacing: JSON?
        public var phoneInfo: JSON?
        public var pixelId: JSON?
        public var placementType: JSON?
        public var placements: JSON?
        public var productSetId: JSON?
        public var productSource: JSON?
        public var promotionTargetType: JSON?
        public var promotionType: JSON?
        public var promotionWebsiteType: JSON?
        public var roasBid: JSON?
        public var scheduleEndTime: JSON?
        public var scheduleStartTime: JSON?
        public var scheduleType: JSON?
        public var scheduledBudget: JSON?
        public var searchResultEnabled: JSON?
        public var secondaryOptimizationEvent: JSON?
        public var secondaryStatus: JSON?
        public var shareDisabled: JSON?
        public var skipLearningPhase: JSON?
        public var suggestionAudienceEnabled: JSON?
        public var targetingOptimizationMode: JSON?
        public var targetingSpec: JSON?
        public var vboWindow: JSON?
        public var videoDownloadDisabled: JSON?
        public var viewAttributionWindow: JSON?
        public var zaloIdType: JSON?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            adgroupId: JSON? = nil,
            adgroupName: JSON? = nil,
            advertiserId: JSON? = nil,
            appId: JSON? = nil,
            attributionEventCount: JSON? = nil,
            bidPrice: JSON? = nil,
            bidType: JSON? = nil,
            billingEvent: JSON? = nil,
            budget: JSON? = nil,
            budgetMode: JSON? = nil,
            campaignId: JSON? = nil,
            campaignName: JSON? = nil,
            catalogAuthorizedBcId: JSON? = nil,
            catalogId: JSON? = nil,
            clickAttributionWindow: JSON? = nil,
            commentDisabled: JSON? = nil,
            conversionBidPrice: JSON? = nil,
            createTime: JSON? = nil,
            customConversionId: JSON? = nil,
            dayparting: JSON? = nil,
            deepBidType: JSON? = nil,
            deepCpabid: JSON? = nil,
            deepFunnelEventSource: JSON? = nil,
            deepFunnelEventSourceId: JSON? = nil,
            deepFunnelOptimizationEvent: JSON? = nil,
            deepFunnelOptimizationStatus: JSON? = nil,
            engagedViewAttributionWindow: JSON? = nil,
            identityAuthorizedBcId: JSON? = nil,
            identityId: JSON? = nil,
            identityType: JSON? = nil,
            incentiveOfferType: JSON? = nil,
            messageEventSetId: JSON? = nil,
            messagingAppAccountId: JSON? = nil,
            messagingAppType: JSON? = nil,
            minBudget: JSON? = nil,
            modifyTime: JSON? = nil,
            moviePremiereDate: JSON? = nil,
            operationStatus: JSON? = nil,
            optimizationEvent: JSON? = nil,
            optimizationGoal: JSON? = nil,
            pacing: JSON? = nil,
            phoneInfo: JSON? = nil,
            pixelId: JSON? = nil,
            placementType: JSON? = nil,
            placements: JSON? = nil,
            productSetId: JSON? = nil,
            productSource: JSON? = nil,
            promotionTargetType: JSON? = nil,
            promotionType: JSON? = nil,
            promotionWebsiteType: JSON? = nil,
            roasBid: JSON? = nil,
            scheduleEndTime: JSON? = nil,
            scheduleStartTime: JSON? = nil,
            scheduleType: JSON? = nil,
            scheduledBudget: JSON? = nil,
            searchResultEnabled: JSON? = nil,
            secondaryOptimizationEvent: JSON? = nil,
            secondaryStatus: JSON? = nil,
            shareDisabled: JSON? = nil,
            skipLearningPhase: JSON? = nil,
            suggestionAudienceEnabled: JSON? = nil,
            targetingOptimizationMode: JSON? = nil,
            targetingSpec: JSON? = nil,
            vboWindow: JSON? = nil,
            videoDownloadDisabled: JSON? = nil,
            viewAttributionWindow: JSON? = nil,
            zaloIdType: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.adgroupId = adgroupId
            self.adgroupName = adgroupName
            self.advertiserId = advertiserId
            self.appId = appId
            self.attributionEventCount = attributionEventCount
            self.bidPrice = bidPrice
            self.bidType = bidType
            self.billingEvent = billingEvent
            self.budget = budget
            self.budgetMode = budgetMode
            self.campaignId = campaignId
            self.campaignName = campaignName
            self.catalogAuthorizedBcId = catalogAuthorizedBcId
            self.catalogId = catalogId
            self.clickAttributionWindow = clickAttributionWindow
            self.commentDisabled = commentDisabled
            self.conversionBidPrice = conversionBidPrice
            self.createTime = createTime
            self.customConversionId = customConversionId
            self.dayparting = dayparting
            self.deepBidType = deepBidType
            self.deepCpabid = deepCpabid
            self.deepFunnelEventSource = deepFunnelEventSource
            self.deepFunnelEventSourceId = deepFunnelEventSourceId
            self.deepFunnelOptimizationEvent = deepFunnelOptimizationEvent
            self.deepFunnelOptimizationStatus = deepFunnelOptimizationStatus
            self.engagedViewAttributionWindow = engagedViewAttributionWindow
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityId = identityId
            self.identityType = identityType
            self.incentiveOfferType = incentiveOfferType
            self.messageEventSetId = messageEventSetId
            self.messagingAppAccountId = messagingAppAccountId
            self.messagingAppType = messagingAppType
            self.minBudget = minBudget
            self.modifyTime = modifyTime
            self.moviePremiereDate = moviePremiereDate
            self.operationStatus = operationStatus
            self.optimizationEvent = optimizationEvent
            self.optimizationGoal = optimizationGoal
            self.pacing = pacing
            self.phoneInfo = phoneInfo
            self.pixelId = pixelId
            self.placementType = placementType
            self.placements = placements
            self.productSetId = productSetId
            self.productSource = productSource
            self.promotionTargetType = promotionTargetType
            self.promotionType = promotionType
            self.promotionWebsiteType = promotionWebsiteType
            self.roasBid = roasBid
            self.scheduleEndTime = scheduleEndTime
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.scheduledBudget = scheduledBudget
            self.searchResultEnabled = searchResultEnabled
            self.secondaryOptimizationEvent = secondaryOptimizationEvent
            self.secondaryStatus = secondaryStatus
            self.shareDisabled = shareDisabled
            self.skipLearningPhase = skipLearningPhase
            self.suggestionAudienceEnabled = suggestionAudienceEnabled
            self.targetingOptimizationMode = targetingOptimizationMode
            self.targetingSpec = targetingSpec
            self.vboWindow = vboWindow
            self.videoDownloadDisabled = videoDownloadDisabled
            self.viewAttributionWindow = viewAttributionWindow
            self.zaloIdType = zaloIdType
            self.additional = additional
        }
    }
}
