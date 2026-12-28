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
    public struct Adgroup: Adgroup.Interface, Sendable {
        public protocol Interface {
            var status: TikTokBusinessContracts1.Adgroup.Status { get }
            func create(_ request: TikTokBusinessContracts1.Adgroup.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Adgroup.Reply.Create
            func get(_ query: TikTokBusinessContracts1.Adgroup.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Adgroup.Reply.Get
            func update(_ request: TikTokBusinessContracts1.Adgroup.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Adgroup.Reply.Update
            func quota(_ query: TikTokBusinessContracts1.Adgroup.Request.QuotaQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Adgroup.Reply.Quota
        }
    }
}

extension TikTokBusinessContracts1.Adgroup: HTTP.Interface {}

extension TikTokBusinessContracts1.Adgroup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/adgroup/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Adgroup.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Adgroup.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Adgroup.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Adgroup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/adgroup/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Adgroup.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Adgroup.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Adgroup.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Adgroup.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/adgroup/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Adgroup.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Adgroup.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Adgroup.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Adgroup.Quota: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/adgroup/quota"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Adgroup.Request.QuotaQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Adgroup.Reply.Quota.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Adgroup.Reply.Quota.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Adgroup {
    public enum Request {}
}

extension TikTokBusinessContracts1.Adgroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var adgroupName: String
        public var advertiserId: String
        public var billingEvent: String
        public var budget: JSON.Decimal
        public var budgetMode: String
        public var campaignId: String
        public var optimizationGoal: String
        public var pacing: String
        public var scheduleStartTime: String
        public var scheduleType: String
        public var actions: [TikTokBusinessContracts1.Adgroup.Request.Create.Actions]?
        public var adgroupAppProfilePageState: String?
        public var ageGroups: [String]?
        public var appConfig: [TikTokBusinessContracts1.Adgroup.Request.Create.AppConfig]?
        public var appId: String?
        public var attributionEventCount: String?
        public var audienceIds: [String]?
        public var audienceRule: JSON?
        public var audienceType: String?
        public var automatedKeywordsEnabled: Bool?
        public var bidDisplayMode: String?
        public var bidPrice: JSON.Decimal?
        public var bidType: String?
        public var blockedPangleAppIds: [String]?
        public var brandSafetyPartner: String?
        public var brandSafetyType: String?
        public var carrierIds: [String]?
        public var catalogAuthorizedBcId: String?
        public var catalogId: String?
        public var categoryExclusionIds: [String]?
        public var clickAttributionWindow: String?
        public var commentDisabled: Bool?
        public var contextualTagIds: [String]?
        public var conversionBidPrice: JSON.Decimal?
        public var creativeMaterialMode: String?
        public var customConversionId: String?
        public var dayparting: String?
        public var deepBidType: String?
        public var deepCpaBid: JSON.Decimal?
        public var deepFunnelEventSource: String?
        public var deepFunnelEventSourceId: String?
        public var deepFunnelOptimizationEvent: String?
        public var deepFunnelOptimizationStatus: String?
        public var deviceModelIds: [String]?
        public var devicePriceRanges: [Int64]?
        public var engagedViewAttributionWindow: String?
        public var excludedAudienceIds: [String]?
        public var excludedCustomActions: [TikTokBusinessContracts1.Adgroup.Request.Create.ExcludedCustomActions]?
        public var excludedPangleAudiencePackageIds: [String]?
        public var frequency: Double?
        public var frequencySchedule: Double?
        public var gender: String?
        public var householdIncome: [String]?
        public var identityAuthorizedBcId: String?
        public var identityId: String?
        public var identityType: String?
        public var includedCustomActions: [TikTokBusinessContracts1.Adgroup.Request.Create.IncludedCustomActions]?
        public var includedPangleAudiencePackageIds: [String]?
        public var interestCategoryIds: [String]?
        public var interestKeywordIds: [String]?
        public var ios14Targeting: String?
        public var isHfss: Bool?
        public var isLhfCompliance: Bool?
        public var ispIds: [String]?
        public var languages: [String]?
        public var locationIds: [String]?
        public var messageEventSetId: String?
        public var messagingAppAccountId: String?
        public var messagingAppType: String?
        public var minAndroidVersion: String?
        public var minIosVersion: String?
        public var networkTypes: [String]?
        public var nextDayRetention: Double?
        public var operatingSystems: [String]?
        public var operationStatus: String?
        public var optimizationEvent: String?
        public var phoneNumber: String?
        public var phoneRegionCallingCode: String?
        public var phoneRegionCode: String?
        public var pixelId: String?
        public var placementType: String?
        public var placements: [String]?
        public var productSource: String?
        public var promotionTargetType: String?
        public var promotionType: String?
        public var promotionWebsiteType: String?
        public var purchaseIntentionKeywordIds: [String]?
        public var requestId: String?
        public var roasBid: Double?
        public var savedAudienceId: String?
        public var scheduleEndTime: String?
        public var searchKeywords: [TikTokBusinessContracts1.Adgroup.Request.Create.SearchKeywords]?
        public var searchResultEnabled: Bool?
        public var secondaryOptimizationEvent: String?
        public var shareDisabled: Bool?
        public var shoppingAdsRetargetingActionsDays: Int64?
        public var shoppingAdsRetargetingCustomAudienceRelation: String?
        public var shoppingAdsRetargetingType: String?
        public var shoppingAdsType: String?
        public var skipLearningPhase: Bool?
        public var smartAudienceEnabled: Bool?
        public var smartInterestBehaviorEnabled: Bool?
        public var spendingPower: String?
        public var statisticType: String?
        public var storeAuthorizedBcId: String?
        public var storeId: String?
        public var tiktokSubplacements: [String]?
        public var vboWindow: String?
        public var verticalSensitivityId: String?
        public var videoDownloadDisabled: Bool?
        public var viewAttributionWindow: String?
        public var zipcodeIds: [String]?

        @inline(never)
        public init(
            adgroupName: String,
            advertiserId: String,
            billingEvent: String,
            budget: JSON.Decimal,
            budgetMode: String,
            campaignId: String,
            optimizationGoal: String,
            pacing: String,
            scheduleStartTime: String,
            scheduleType: String,
            actions: [TikTokBusinessContracts1.Adgroup.Request.Create.Actions]? = nil,
            adgroupAppProfilePageState: String? = nil,
            ageGroups: [String]? = nil,
            appConfig: [TikTokBusinessContracts1.Adgroup.Request.Create.AppConfig]? = nil,
            appId: String? = nil,
            attributionEventCount: String? = nil,
            audienceIds: [String]? = nil,
            audienceRule: JSON? = nil,
            audienceType: String? = nil,
            automatedKeywordsEnabled: Bool? = nil,
            bidDisplayMode: String? = nil,
            bidPrice: JSON.Decimal? = nil,
            bidType: String? = nil,
            blockedPangleAppIds: [String]? = nil,
            brandSafetyPartner: String? = nil,
            brandSafetyType: String? = nil,
            carrierIds: [String]? = nil,
            catalogAuthorizedBcId: String? = nil,
            catalogId: String? = nil,
            categoryExclusionIds: [String]? = nil,
            clickAttributionWindow: String? = nil,
            commentDisabled: Bool? = nil,
            contextualTagIds: [String]? = nil,
            conversionBidPrice: JSON.Decimal? = nil,
            creativeMaterialMode: String? = nil,
            customConversionId: String? = nil,
            dayparting: String? = nil,
            deepBidType: String? = nil,
            deepCpaBid: JSON.Decimal? = nil,
            deepFunnelEventSource: String? = nil,
            deepFunnelEventSourceId: String? = nil,
            deepFunnelOptimizationEvent: String? = nil,
            deepFunnelOptimizationStatus: String? = nil,
            deviceModelIds: [String]? = nil,
            devicePriceRanges: [Int64]? = nil,
            engagedViewAttributionWindow: String? = nil,
            excludedAudienceIds: [String]? = nil,
            excludedCustomActions: [TikTokBusinessContracts1.Adgroup.Request.Create.ExcludedCustomActions]? = nil,
            excludedPangleAudiencePackageIds: [String]? = nil,
            frequency: Double? = nil,
            frequencySchedule: Double? = nil,
            gender: String? = nil,
            householdIncome: [String]? = nil,
            identityAuthorizedBcId: String? = nil,
            identityId: String? = nil,
            identityType: String? = nil,
            includedCustomActions: [TikTokBusinessContracts1.Adgroup.Request.Create.IncludedCustomActions]? = nil,
            includedPangleAudiencePackageIds: [String]? = nil,
            interestCategoryIds: [String]? = nil,
            interestKeywordIds: [String]? = nil,
            ios14Targeting: String? = nil,
            isHfss: Bool? = nil,
            isLhfCompliance: Bool? = nil,
            ispIds: [String]? = nil,
            languages: [String]? = nil,
            locationIds: [String]? = nil,
            messageEventSetId: String? = nil,
            messagingAppAccountId: String? = nil,
            messagingAppType: String? = nil,
            minAndroidVersion: String? = nil,
            minIosVersion: String? = nil,
            networkTypes: [String]? = nil,
            nextDayRetention: Double? = nil,
            operatingSystems: [String]? = nil,
            operationStatus: String? = nil,
            optimizationEvent: String? = nil,
            phoneNumber: String? = nil,
            phoneRegionCallingCode: String? = nil,
            phoneRegionCode: String? = nil,
            pixelId: String? = nil,
            placementType: String? = nil,
            placements: [String]? = nil,
            productSource: String? = nil,
            promotionTargetType: String? = nil,
            promotionType: String? = nil,
            promotionWebsiteType: String? = nil,
            purchaseIntentionKeywordIds: [String]? = nil,
            requestId: String? = nil,
            roasBid: Double? = nil,
            savedAudienceId: String? = nil,
            scheduleEndTime: String? = nil,
            searchKeywords: [TikTokBusinessContracts1.Adgroup.Request.Create.SearchKeywords]? = nil,
            searchResultEnabled: Bool? = nil,
            secondaryOptimizationEvent: String? = nil,
            shareDisabled: Bool? = nil,
            shoppingAdsRetargetingActionsDays: Int64? = nil,
            shoppingAdsRetargetingCustomAudienceRelation: String? = nil,
            shoppingAdsRetargetingType: String? = nil,
            shoppingAdsType: String? = nil,
            skipLearningPhase: Bool? = nil,
            smartAudienceEnabled: Bool? = nil,
            smartInterestBehaviorEnabled: Bool? = nil,
            spendingPower: String? = nil,
            statisticType: String? = nil,
            storeAuthorizedBcId: String? = nil,
            storeId: String? = nil,
            tiktokSubplacements: [String]? = nil,
            vboWindow: String? = nil,
            verticalSensitivityId: String? = nil,
            videoDownloadDisabled: Bool? = nil,
            viewAttributionWindow: String? = nil,
            zipcodeIds: [String]? = nil
        ) {
            self.adgroupName = adgroupName
            self.advertiserId = advertiserId
            self.billingEvent = billingEvent
            self.budget = budget
            self.budgetMode = budgetMode
            self.campaignId = campaignId
            self.optimizationGoal = optimizationGoal
            self.pacing = pacing
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.actions = actions
            self.adgroupAppProfilePageState = adgroupAppProfilePageState
            self.ageGroups = ageGroups
            self.appConfig = appConfig
            self.appId = appId
            self.attributionEventCount = attributionEventCount
            self.audienceIds = audienceIds
            self.audienceRule = audienceRule
            self.audienceType = audienceType
            self.automatedKeywordsEnabled = automatedKeywordsEnabled
            self.bidDisplayMode = bidDisplayMode
            self.bidPrice = bidPrice
            self.bidType = bidType
            self.blockedPangleAppIds = blockedPangleAppIds
            self.brandSafetyPartner = brandSafetyPartner
            self.brandSafetyType = brandSafetyType
            self.carrierIds = carrierIds
            self.catalogAuthorizedBcId = catalogAuthorizedBcId
            self.catalogId = catalogId
            self.categoryExclusionIds = categoryExclusionIds
            self.clickAttributionWindow = clickAttributionWindow
            self.commentDisabled = commentDisabled
            self.contextualTagIds = contextualTagIds
            self.conversionBidPrice = conversionBidPrice
            self.creativeMaterialMode = creativeMaterialMode
            self.customConversionId = customConversionId
            self.dayparting = dayparting
            self.deepBidType = deepBidType
            self.deepCpaBid = deepCpaBid
            self.deepFunnelEventSource = deepFunnelEventSource
            self.deepFunnelEventSourceId = deepFunnelEventSourceId
            self.deepFunnelOptimizationEvent = deepFunnelOptimizationEvent
            self.deepFunnelOptimizationStatus = deepFunnelOptimizationStatus
            self.deviceModelIds = deviceModelIds
            self.devicePriceRanges = devicePriceRanges
            self.engagedViewAttributionWindow = engagedViewAttributionWindow
            self.excludedAudienceIds = excludedAudienceIds
            self.excludedCustomActions = excludedCustomActions
            self.excludedPangleAudiencePackageIds = excludedPangleAudiencePackageIds
            self.frequency = frequency
            self.frequencySchedule = frequencySchedule
            self.gender = gender
            self.householdIncome = householdIncome
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityId = identityId
            self.identityType = identityType
            self.includedCustomActions = includedCustomActions
            self.includedPangleAudiencePackageIds = includedPangleAudiencePackageIds
            self.interestCategoryIds = interestCategoryIds
            self.interestKeywordIds = interestKeywordIds
            self.ios14Targeting = ios14Targeting
            self.isHfss = isHfss
            self.isLhfCompliance = isLhfCompliance
            self.ispIds = ispIds
            self.languages = languages
            self.locationIds = locationIds
            self.messageEventSetId = messageEventSetId
            self.messagingAppAccountId = messagingAppAccountId
            self.messagingAppType = messagingAppType
            self.minAndroidVersion = minAndroidVersion
            self.minIosVersion = minIosVersion
            self.networkTypes = networkTypes
            self.nextDayRetention = nextDayRetention
            self.operatingSystems = operatingSystems
            self.operationStatus = operationStatus
            self.optimizationEvent = optimizationEvent
            self.phoneNumber = phoneNumber
            self.phoneRegionCallingCode = phoneRegionCallingCode
            self.phoneRegionCode = phoneRegionCode
            self.pixelId = pixelId
            self.placementType = placementType
            self.placements = placements
            self.productSource = productSource
            self.promotionTargetType = promotionTargetType
            self.promotionType = promotionType
            self.promotionWebsiteType = promotionWebsiteType
            self.purchaseIntentionKeywordIds = purchaseIntentionKeywordIds
            self.requestId = requestId
            self.roasBid = roasBid
            self.savedAudienceId = savedAudienceId
            self.scheduleEndTime = scheduleEndTime
            self.searchKeywords = searchKeywords
            self.searchResultEnabled = searchResultEnabled
            self.secondaryOptimizationEvent = secondaryOptimizationEvent
            self.shareDisabled = shareDisabled
            self.shoppingAdsRetargetingActionsDays = shoppingAdsRetargetingActionsDays
            self.shoppingAdsRetargetingCustomAudienceRelation = shoppingAdsRetargetingCustomAudienceRelation
            self.shoppingAdsRetargetingType = shoppingAdsRetargetingType
            self.shoppingAdsType = shoppingAdsType
            self.skipLearningPhase = skipLearningPhase
            self.smartAudienceEnabled = smartAudienceEnabled
            self.smartInterestBehaviorEnabled = smartInterestBehaviorEnabled
            self.spendingPower = spendingPower
            self.statisticType = statisticType
            self.storeAuthorizedBcId = storeAuthorizedBcId
            self.storeId = storeId
            self.tiktokSubplacements = tiktokSubplacements
            self.vboWindow = vboWindow
            self.verticalSensitivityId = verticalSensitivityId
            self.videoDownloadDisabled = videoDownloadDisabled
            self.viewAttributionWindow = viewAttributionWindow
            self.zipcodeIds = zipcodeIds
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var filtering: JSON.Text<TikTokBusinessContracts1.Adgroup.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?
        public var fields: JSON.Text<[String]>?
        public var excludeFieldTypesInResponse: JSON.Text<[String]>?

        public init(
            advertiserId: String,
            filtering: JSON.Text<TikTokBusinessContracts1.Adgroup.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            fields: JSON.Text<[String]>? = nil,
            excludeFieldTypesInResponse: JSON.Text<[String]>? = nil
        ) {
            self.advertiserId = advertiserId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
            self.fields = fields
            self.excludeFieldTypesInResponse = excludeFieldTypesInResponse
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var adgroupId: String
        public var advertiserId: String
        public var actions: [TikTokBusinessContracts1.Adgroup.Request.Update.Actions]?
        public var adgroupName: String?
        public var ageGroups: [String]?
        public var audienceIds: [String]?
        public var audienceRule: JSON?
        public var audienceType: String?
        public var autoTargetingEnabled: Bool?
        public var automatedKeywordsEnabled: Bool?
        public var bidPrice: JSON.Decimal?
        public var bidType: String?
        public var blockedPangleAppIds: [String]?
        public var brandSafetyType: String?
        public var budget: JSON.Decimal?
        public var carrierIds: [String]?
        public var catalogAuthorizedBcId: String?
        public var categoryExclusionIds: [String]?
        public var commentDisabled: Bool?
        public var contextualTagIds: [String]?
        public var conversionBidPrice: JSON.Decimal?
        public var dayparting: String?
        public var deepBidType: String?
        public var deepCpaBid: JSON.Decimal?
        public var deepFunnelEventSource: String?
        public var deepFunnelEventSourceId: String?
        public var deepFunnelOptimizationEvent: String?
        public var deepFunnelOptimizationStatus: String?
        public var deviceModelIds: [String]?
        public var devicePriceRanges: [Int64]?
        public var excludeAgeUnderEighteen: Bool?
        public var excludedAudienceIds: [String]?
        public var excludedCustomActions: [TikTokBusinessContracts1.Adgroup.Request.Update.ExcludedCustomActions]?
        public var excludedPangleAudiencePackageIds: [String]?
        public var frequency: Int64?
        public var frequencySchedule: Int64?
        public var gender: String?
        public var householdIncome: [String]?
        public var includedCustomActions: [TikTokBusinessContracts1.Adgroup.Request.Update.IncludedCustomActions]?
        public var includedPangleAudiencePackageIds: [String]?
        public var interestCategoryIds: [String]?
        public var interestKeywordIds: [String]?
        public var ios14Targeting: String?
        public var isHfss: Bool?
        public var isLhfCompliance: Bool?
        public var ispIds: [String]?
        public var languages: [String]?
        public var locationIds: [String]?
        public var minAndroidVersion: String?
        public var minIosVersion: String?
        public var networkTypes: [String]?
        public var nextDayRetention: Double?
        public var operatingSystems: [String]?
        public var pacing: String?
        public var purchaseIntentionKeywordIds: [String]?
        public var roasBid: Double?
        public var savedAudienceId: String?
        public var scheduleEndTime: String?
        public var scheduleStartTime: String?
        public var scheduleType: String?
        public var searchKeywords: [TikTokBusinessContracts1.Adgroup.Request.Update.SearchKeywords]?
        public var searchResultEnabled: Bool?
        public var secondaryOptimizationEvent: String?
        public var shareDisabled: Bool?
        public var shoppingAdsRetargetingActionsDays: Int64?
        public var shoppingAdsRetargetingCustomAudienceRelation: String?
        public var shoppingAdsRetargetingType: String?
        public var smartAudienceEnabled: Bool?
        public var smartInterestBehaviorEnabled: Bool?
        public var spendingPower: String?
        public var targetingExpansion: TikTokBusinessContracts1.Adgroup.Request.Update.TargetingExpansion?
        public var verticalSensitivityId: String?
        public var zipcodeIds: [String]?

        @inline(never)
        public init(
            adgroupId: String,
            advertiserId: String,
            actions: [TikTokBusinessContracts1.Adgroup.Request.Update.Actions]? = nil,
            adgroupName: String? = nil,
            ageGroups: [String]? = nil,
            audienceIds: [String]? = nil,
            audienceRule: JSON? = nil,
            audienceType: String? = nil,
            autoTargetingEnabled: Bool? = nil,
            automatedKeywordsEnabled: Bool? = nil,
            bidPrice: JSON.Decimal? = nil,
            bidType: String? = nil,
            blockedPangleAppIds: [String]? = nil,
            brandSafetyType: String? = nil,
            budget: JSON.Decimal? = nil,
            carrierIds: [String]? = nil,
            catalogAuthorizedBcId: String? = nil,
            categoryExclusionIds: [String]? = nil,
            commentDisabled: Bool? = nil,
            contextualTagIds: [String]? = nil,
            conversionBidPrice: JSON.Decimal? = nil,
            dayparting: String? = nil,
            deepBidType: String? = nil,
            deepCpaBid: JSON.Decimal? = nil,
            deepFunnelEventSource: String? = nil,
            deepFunnelEventSourceId: String? = nil,
            deepFunnelOptimizationEvent: String? = nil,
            deepFunnelOptimizationStatus: String? = nil,
            deviceModelIds: [String]? = nil,
            devicePriceRanges: [Int64]? = nil,
            excludeAgeUnderEighteen: Bool? = nil,
            excludedAudienceIds: [String]? = nil,
            excludedCustomActions: [TikTokBusinessContracts1.Adgroup.Request.Update.ExcludedCustomActions]? = nil,
            excludedPangleAudiencePackageIds: [String]? = nil,
            frequency: Int64? = nil,
            frequencySchedule: Int64? = nil,
            gender: String? = nil,
            householdIncome: [String]? = nil,
            includedCustomActions: [TikTokBusinessContracts1.Adgroup.Request.Update.IncludedCustomActions]? = nil,
            includedPangleAudiencePackageIds: [String]? = nil,
            interestCategoryIds: [String]? = nil,
            interestKeywordIds: [String]? = nil,
            ios14Targeting: String? = nil,
            isHfss: Bool? = nil,
            isLhfCompliance: Bool? = nil,
            ispIds: [String]? = nil,
            languages: [String]? = nil,
            locationIds: [String]? = nil,
            minAndroidVersion: String? = nil,
            minIosVersion: String? = nil,
            networkTypes: [String]? = nil,
            nextDayRetention: Double? = nil,
            operatingSystems: [String]? = nil,
            pacing: String? = nil,
            purchaseIntentionKeywordIds: [String]? = nil,
            roasBid: Double? = nil,
            savedAudienceId: String? = nil,
            scheduleEndTime: String? = nil,
            scheduleStartTime: String? = nil,
            scheduleType: String? = nil,
            searchKeywords: [TikTokBusinessContracts1.Adgroup.Request.Update.SearchKeywords]? = nil,
            searchResultEnabled: Bool? = nil,
            secondaryOptimizationEvent: String? = nil,
            shareDisabled: Bool? = nil,
            shoppingAdsRetargetingActionsDays: Int64? = nil,
            shoppingAdsRetargetingCustomAudienceRelation: String? = nil,
            shoppingAdsRetargetingType: String? = nil,
            smartAudienceEnabled: Bool? = nil,
            smartInterestBehaviorEnabled: Bool? = nil,
            spendingPower: String? = nil,
            targetingExpansion: TikTokBusinessContracts1.Adgroup.Request.Update.TargetingExpansion? = nil,
            verticalSensitivityId: String? = nil,
            zipcodeIds: [String]? = nil
        ) {
            self.adgroupId = adgroupId
            self.advertiserId = advertiserId
            self.actions = actions
            self.adgroupName = adgroupName
            self.ageGroups = ageGroups
            self.audienceIds = audienceIds
            self.audienceRule = audienceRule
            self.audienceType = audienceType
            self.autoTargetingEnabled = autoTargetingEnabled
            self.automatedKeywordsEnabled = automatedKeywordsEnabled
            self.bidPrice = bidPrice
            self.bidType = bidType
            self.blockedPangleAppIds = blockedPangleAppIds
            self.brandSafetyType = brandSafetyType
            self.budget = budget
            self.carrierIds = carrierIds
            self.catalogAuthorizedBcId = catalogAuthorizedBcId
            self.categoryExclusionIds = categoryExclusionIds
            self.commentDisabled = commentDisabled
            self.contextualTagIds = contextualTagIds
            self.conversionBidPrice = conversionBidPrice
            self.dayparting = dayparting
            self.deepBidType = deepBidType
            self.deepCpaBid = deepCpaBid
            self.deepFunnelEventSource = deepFunnelEventSource
            self.deepFunnelEventSourceId = deepFunnelEventSourceId
            self.deepFunnelOptimizationEvent = deepFunnelOptimizationEvent
            self.deepFunnelOptimizationStatus = deepFunnelOptimizationStatus
            self.deviceModelIds = deviceModelIds
            self.devicePriceRanges = devicePriceRanges
            self.excludeAgeUnderEighteen = excludeAgeUnderEighteen
            self.excludedAudienceIds = excludedAudienceIds
            self.excludedCustomActions = excludedCustomActions
            self.excludedPangleAudiencePackageIds = excludedPangleAudiencePackageIds
            self.frequency = frequency
            self.frequencySchedule = frequencySchedule
            self.gender = gender
            self.householdIncome = householdIncome
            self.includedCustomActions = includedCustomActions
            self.includedPangleAudiencePackageIds = includedPangleAudiencePackageIds
            self.interestCategoryIds = interestCategoryIds
            self.interestKeywordIds = interestKeywordIds
            self.ios14Targeting = ios14Targeting
            self.isHfss = isHfss
            self.isLhfCompliance = isLhfCompliance
            self.ispIds = ispIds
            self.languages = languages
            self.locationIds = locationIds
            self.minAndroidVersion = minAndroidVersion
            self.minIosVersion = minIosVersion
            self.networkTypes = networkTypes
            self.nextDayRetention = nextDayRetention
            self.operatingSystems = operatingSystems
            self.pacing = pacing
            self.purchaseIntentionKeywordIds = purchaseIntentionKeywordIds
            self.roasBid = roasBid
            self.savedAudienceId = savedAudienceId
            self.scheduleEndTime = scheduleEndTime
            self.scheduleStartTime = scheduleStartTime
            self.scheduleType = scheduleType
            self.searchKeywords = searchKeywords
            self.searchResultEnabled = searchResultEnabled
            self.secondaryOptimizationEvent = secondaryOptimizationEvent
            self.shareDisabled = shareDisabled
            self.shoppingAdsRetargetingActionsDays = shoppingAdsRetargetingActionsDays
            self.shoppingAdsRetargetingCustomAudienceRelation = shoppingAdsRetargetingCustomAudienceRelation
            self.shoppingAdsRetargetingType = shoppingAdsRetargetingType
            self.smartAudienceEnabled = smartAudienceEnabled
            self.smartInterestBehaviorEnabled = smartInterestBehaviorEnabled
            self.spendingPower = spendingPower
            self.targetingExpansion = targetingExpansion
            self.verticalSensitivityId = verticalSensitivityId
            self.zipcodeIds = zipcodeIds
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QuotaQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String

        public init(advertiserId: String) {
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts1.Adgroup {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Adgroup.Reply {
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

extension TikTokBusinessContracts1.Adgroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Adgroup.Reply {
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

extension TikTokBusinessContracts1.Adgroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quota: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Adgroup.Reply.Quota.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Adgroup.Reply.Quota.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var actionCategoryIds: [String]?
        public var actionPeriod: Int64?
        public var actionScene: String?
        public var videoUserActions: [String]?

        public init(actionCategoryIds: [String]? = nil, actionPeriod: Int64? = nil, actionScene: String? = nil, videoUserActions: [String]? = nil) {
            self.actionCategoryIds = actionCategoryIds
            self.actionPeriod = actionPeriod
            self.actionScene = actionScene
            self.videoUserActions = videoUserActions
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppConfig: Hashable, Sendable, JSON.Coded {
        public var appId: String?

        public init(appId: String? = nil) {
            self.appId = appId
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExcludedCustomActions: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var days: Int64?

        public init(code: String? = nil, days: Int64? = nil) {
            self.code = code
            self.days = days
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludedCustomActions: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var days: Int64?

        public init(code: String? = nil, days: Int64? = nil) {
            self.code = code
            self.days = days
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchKeywords: Hashable, Sendable, JSON.Coded {
        public var keyword: String?
        public var keywordBid: JSON.Decimal?
        public var keywordBidType: String?
        public var matchType: String?

        public init(keyword: String? = nil, keywordBid: JSON.Decimal? = nil, keywordBidType: String? = nil, matchType: String? = nil) {
            self.keyword = keyword
            self.keywordBid = keywordBid
            self.keywordBidType = keywordBidType
            self.matchType = matchType
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var adgroupIds: [String]?
        public var adgroupName: String?
        public var bidStrategy: String?
        public var billingEvents: [String]?
        public var buyingTypes: [String]?
        public var campaignIds: [String]?
        public var campaignSystemOrigins: [String]?
        public var creationFilterEndTime: String?
        public var creationFilterStartTime: String?
        public var creativeMaterialMode: String?
        public var objectiveType: String?
        public var optimizationGoal: String?
        public var primaryStatus: String?
        public var promotionType: String?
        public var secondaryStatus: String?
        public var splitTestEnabled: Bool?

        public init(
            adgroupIds: [String]? = nil,
            adgroupName: String? = nil,
            bidStrategy: String? = nil,
            billingEvents: [String]? = nil,
            buyingTypes: [String]? = nil,
            campaignIds: [String]? = nil,
            campaignSystemOrigins: [String]? = nil,
            creationFilterEndTime: String? = nil,
            creationFilterStartTime: String? = nil,
            creativeMaterialMode: String? = nil,
            objectiveType: String? = nil,
            optimizationGoal: String? = nil,
            primaryStatus: String? = nil,
            promotionType: String? = nil,
            secondaryStatus: String? = nil,
            splitTestEnabled: Bool? = nil
        ) {
            self.adgroupIds = adgroupIds
            self.adgroupName = adgroupName
            self.bidStrategy = bidStrategy
            self.billingEvents = billingEvents
            self.buyingTypes = buyingTypes
            self.campaignIds = campaignIds
            self.campaignSystemOrigins = campaignSystemOrigins
            self.creationFilterEndTime = creationFilterEndTime
            self.creationFilterStartTime = creationFilterStartTime
            self.creativeMaterialMode = creativeMaterialMode
            self.objectiveType = objectiveType
            self.optimizationGoal = optimizationGoal
            self.primaryStatus = primaryStatus
            self.promotionType = promotionType
            self.secondaryStatus = secondaryStatus
            self.splitTestEnabled = splitTestEnabled
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var actionCategoryIds: [String]?
        public var actionPeriod: Int64?
        public var actionScene: String?
        public var videoUserActions: [String]?

        public init(actionCategoryIds: [String]? = nil, actionPeriod: Int64? = nil, actionScene: String? = nil, videoUserActions: [String]? = nil) {
            self.actionCategoryIds = actionCategoryIds
            self.actionPeriod = actionPeriod
            self.actionScene = actionScene
            self.videoUserActions = videoUserActions
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExcludedCustomActions: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var days: Int64?

        public init(code: String? = nil, days: Int64? = nil) {
            self.code = code
            self.days = days
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludedCustomActions: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var days: Int64?

        public init(code: String? = nil, days: Int64? = nil) {
            self.code = code
            self.days = days
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchKeywords: Hashable, Sendable, JSON.Coded {
        public var keyword: String?
        public var keywordBid: JSON.Decimal?
        public var keywordBidType: String?
        public var matchType: String?

        public init(keyword: String? = nil, keywordBid: JSON.Decimal? = nil, keywordBidType: String? = nil, matchType: String? = nil) {
            self.keyword = keyword
            self.keywordBid = keywordBid
            self.keywordBidType = keywordBidType
            self.matchType = matchType
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetingExpansion: Hashable, Sendable, JSON.Coded {
        public var expansionEnabled: Bool?
        public var expansionTypes: [String]?

        public init(expansionEnabled: Bool? = nil, expansionTypes: [String]? = nil) {
            self.expansionEnabled = expansionEnabled
            self.expansionTypes = expansionTypes
        }
    }
}

extension TikTokBusinessContracts1.Adgroup.Reply.Quota {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var totalAdgroupQuota: JSON?
        public var usedAdgroupQuota: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(totalAdgroupQuota: JSON? = nil, usedAdgroupQuota: JSON? = nil, additional: [String: JSON] = [:]) {
            self.totalAdgroupQuota = totalAdgroupQuota
            self.usedAdgroupQuota = usedAdgroupQuota
            self.additional = additional
        }
    }
}
