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
    public struct Campaign: Campaign.Interface, Sendable {
        public protocol Interface {
            var status: TikTokBusinessContracts3.SmartPlus.Campaign.Status { get }
            func create(_ request: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Create
            func get(_ query: TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Get
            func update(_ request: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Update
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign: HTTP.Interface {}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/smart_plus/campaign/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/smart_plus/campaign/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/smart_plus/campaign/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.SmartPlus.Campaign.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign {
    public enum Request {}
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var campaignName: String
        public var objectiveType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.ObjectiveType
        public var requestId: String
        public var appId: String?
        public var appPromotionType: String?
        public var bidAlignType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.BidAlignType?
        public var budget: JSON.Decimal?
        public var budgetMode: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.BudgetMode?
        public var budgetOptimizeOn: Bool?
        public var campaignAppProfilePageState: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CampaignAppProfilePageState?
        public var campaignType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CampaignType?
        public var catalogEnabled: Bool?
        public var catalogType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CatalogType?
        public var disableSkanCampaign: Bool?
        public var isAdvancedDedicatedCampaign: Bool?
        public var isPromotionalCampaign: Bool?
        public var openApiPartner: String?
        public var operationStatus: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.OperationStatus?
        public var poNumber: String?
        public var postbackWindowMode: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.PostbackWindowMode?
        public var salesDestination: String?
        public var specialIndustries: [TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.SpecialIndustries]?

        public init(
            advertiserId: String,
            campaignName: String,
            objectiveType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.ObjectiveType,
            requestId: String,
            appId: String? = nil,
            appPromotionType: String? = nil,
            bidAlignType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.BidAlignType? = nil,
            budget: JSON.Decimal? = nil,
            budgetMode: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.BudgetMode? = nil,
            budgetOptimizeOn: Bool? = nil,
            campaignAppProfilePageState: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CampaignAppProfilePageState? = nil,
            campaignType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CampaignType? = nil,
            catalogEnabled: Bool? = nil,
            catalogType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CatalogType? = nil,
            disableSkanCampaign: Bool? = nil,
            isAdvancedDedicatedCampaign: Bool? = nil,
            isPromotionalCampaign: Bool? = nil,
            openApiPartner: String? = nil,
            operationStatus: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.OperationStatus? = nil,
            poNumber: String? = nil,
            postbackWindowMode: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.PostbackWindowMode? = nil,
            salesDestination: String? = nil,
            specialIndustries: [TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.SpecialIndustries]? = nil
        ) {
            self.advertiserId = advertiserId
            self.campaignName = campaignName
            self.objectiveType = objectiveType
            self.requestId = requestId
            self.appId = appId
            self.appPromotionType = appPromotionType
            self.bidAlignType = bidAlignType
            self.budget = budget
            self.budgetMode = budgetMode
            self.budgetOptimizeOn = budgetOptimizeOn
            self.campaignAppProfilePageState = campaignAppProfilePageState
            self.campaignType = campaignType
            self.catalogEnabled = catalogEnabled
            self.catalogType = catalogType
            self.disableSkanCampaign = disableSkanCampaign
            self.isAdvancedDedicatedCampaign = isAdvancedDedicatedCampaign
            self.isPromotionalCampaign = isPromotionalCampaign
            self.openApiPartner = openApiPartner
            self.operationStatus = operationStatus
            self.poNumber = poNumber
            self.postbackWindowMode = postbackWindowMode
            self.salesDestination = salesDestination
            self.specialIndustries = specialIndustries
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var fields: JSON.Text<[String]>?
        public var filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            advertiserId: String,
            fields: JSON.Text<[String]>? = nil,
            filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.advertiserId = advertiserId
            self.fields = fields
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var campaignId: String
        public var budget: JSON.Decimal?
        public var campaignName: String?
        public var poNumber: String?

        public init(advertiserId: String, campaignId: String, budget: JSON.Decimal? = nil, campaignName: String? = nil, poNumber: String? = nil) {
            self.advertiserId = advertiserId
            self.campaignId = campaignId
            self.budget = budget
            self.campaignName = campaignName
            self.poNumber = poNumber
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign {
    public enum Reply {}
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.BidAlignType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SAN": .san
            case "SKAN": .skan
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .san: "SAN"
        case .skan: "SKAN"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.BudgetMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUDGET_MODE_DYNAMIC_DAILY_BUDGET": .budgetModeDynamicDailyBudget
            case "BUDGET_MODE_TOTAL": .budgetModeTotal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .budgetModeDynamicDailyBudget: "BUDGET_MODE_DYNAMIC_DAILY_BUDGET"
        case .budgetModeTotal: "BUDGET_MODE_TOTAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CampaignAppProfilePageState {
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

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CampaignType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IOS14_CAMPAIGN": .ios14Campaign
            case "REGULAR_CAMPAIGN": .regularCampaign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ios14Campaign: "IOS14_CAMPAIGN"
        case .regularCampaign: "REGULAR_CAMPAIGN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CatalogType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ECOMMERCE": .ecommerce
            case "MINI_SERIES": .miniSeries
            case "TRAVEL_ENTERTAINMENT": .travelEntertainment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecommerce: "ECOMMERCE"
        case .miniSeries: "MINI_SERIES"
        case .travelEntertainment: "TRAVEL_ENTERTAINMENT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.ObjectiveType {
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

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.OperationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENABLE": .enable
            case "FROZEN": .frozen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enable: "ENABLE"
        case .frozen: "FROZEN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.PostbackWindowMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POSTBACK_WINDOW_MODE1": .postbackWindowMode1
            case "POSTBACK_WINDOW_MODE2": .postbackWindowMode2
            case "POSTBACK_WINDOW_MODE3": .postbackWindowMode3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postbackWindowMode1: "POSTBACK_WINDOW_MODE1"
        case .postbackWindowMode2: "POSTBACK_WINDOW_MODE2"
        case .postbackWindowMode3: "POSTBACK_WINDOW_MODE3"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.SpecialIndustries {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "EMPLOYMENT": .employment
            case "HOUSING": .housing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .employment: "EMPLOYMENT"
        case .housing: "HOUSING"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create {
    public enum BidAlignType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case san
        case skan
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create {
    public enum BudgetMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case budgetModeDynamicDailyBudget
        case budgetModeTotal
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create {
    public enum CampaignAppProfilePageState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create {
    public enum CampaignType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ios14Campaign
        case regularCampaign
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create {
    public enum CatalogType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case miniSeries
        case travelEntertainment
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create {
    public enum ObjectiveType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appPromotion
        case leadGeneration
        case webConversions
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create {
    public enum OperationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enable
        case frozen
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create {
    public enum PostbackWindowMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postbackWindowMode1
        case postbackWindowMode2
        case postbackWindowMode3
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create {
    public enum SpecialIndustries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case employment
        case housing
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advertiserId: JSON?
        public var appId: JSON?
        public var appPromotionType: JSON?
        public var bidAlignType: JSON?
        public var budget: JSON?
        public var budgetMode: JSON?
        public var budgetOptimizeOn: JSON?
        public var campaignAppProfilePageState: JSON?
        public var campaignId: JSON?
        public var campaignName: JSON?
        public var campaignType: JSON?
        public var catalogEnabled: JSON?
        public var catalogType: JSON?
        public var createTime: JSON?
        public var disableSkanCampaign: JSON?
        public var isAdvancedDedicatedCampaign: JSON?
        public var isPromotionalCampaign: JSON?
        public var modifyTime: JSON?
        public var objectiveType: JSON?
        public var operationStatus: JSON?
        public var poNumber: JSON?
        public var postbackWindowMode: JSON?
        public var salesDestination: JSON?
        public var secondaryStatus: JSON?
        public var smartPlusAdgroupMode: JSON?
        public var specialIndustries: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            advertiserId: JSON? = nil,
            appId: JSON? = nil,
            appPromotionType: JSON? = nil,
            bidAlignType: JSON? = nil,
            budget: JSON? = nil,
            budgetMode: JSON? = nil,
            budgetOptimizeOn: JSON? = nil,
            campaignAppProfilePageState: JSON? = nil,
            campaignId: JSON? = nil,
            campaignName: JSON? = nil,
            campaignType: JSON? = nil,
            catalogEnabled: JSON? = nil,
            catalogType: JSON? = nil,
            createTime: JSON? = nil,
            disableSkanCampaign: JSON? = nil,
            isAdvancedDedicatedCampaign: JSON? = nil,
            isPromotionalCampaign: JSON? = nil,
            modifyTime: JSON? = nil,
            objectiveType: JSON? = nil,
            operationStatus: JSON? = nil,
            poNumber: JSON? = nil,
            postbackWindowMode: JSON? = nil,
            salesDestination: JSON? = nil,
            secondaryStatus: JSON? = nil,
            smartPlusAdgroupMode: JSON? = nil,
            specialIndustries: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.advertiserId = advertiserId
            self.appId = appId
            self.appPromotionType = appPromotionType
            self.bidAlignType = bidAlignType
            self.budget = budget
            self.budgetMode = budgetMode
            self.budgetOptimizeOn = budgetOptimizeOn
            self.campaignAppProfilePageState = campaignAppProfilePageState
            self.campaignId = campaignId
            self.campaignName = campaignName
            self.campaignType = campaignType
            self.catalogEnabled = catalogEnabled
            self.catalogType = catalogType
            self.createTime = createTime
            self.disableSkanCampaign = disableSkanCampaign
            self.isAdvancedDedicatedCampaign = isAdvancedDedicatedCampaign
            self.isPromotionalCampaign = isPromotionalCampaign
            self.modifyTime = modifyTime
            self.objectiveType = objectiveType
            self.operationStatus = operationStatus
            self.poNumber = poNumber
            self.postbackWindowMode = postbackWindowMode
            self.salesDestination = salesDestination
            self.secondaryStatus = secondaryStatus
            self.smartPlusAdgroupMode = smartPlusAdgroupMode
            self.specialIndustries = specialIndustries
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering.ObjectiveType {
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

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering.PrimaryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATUS_ALL": .statusAll
            case "STATUS_DELETE": .statusDelete
            case "STATUS_DELIVERY_OK": .statusDeliveryOk
            case "STATUS_DISABLE": .statusDisable
            case "STATUS_NOT_DELETE": .statusNotDelete
            case "STATUS_NOT_DELIVERY": .statusNotDelivery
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
        case .statusNotDelete: "STATUS_NOT_DELETE"
        case .statusNotDelivery: "STATUS_NOT_DELIVERY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering.SecondaryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADVERTISER_ACCOUNT_PUNISH": .advertiserAccountPunish
            case "ADVERTISER_CONTRACT_PENDING": .advertiserContractPending
            case "CAMPAIGN_STATUS_ADVERTISER_AUDIT": .campaignStatusAdvertiserAudit
            case "CAMPAIGN_STATUS_ADVERTISER_AUDIT_DENY": .campaignStatusAdvertiserAuditDeny
            case "CAMPAIGN_STATUS_AD_UNAVAILABLE": .campaignStatusAdUnavailable
            case "CAMPAIGN_STATUS_ALL": .campaignStatusAll
            case "CAMPAIGN_STATUS_AWAITING_RELEASE": .campaignStatusAwaitingRelease
            case "CAMPAIGN_STATUS_BUDGET_EXCEED": .campaignStatusBudgetExceed
            case "CAMPAIGN_STATUS_DELETE": .campaignStatusDelete
            case "CAMPAIGN_STATUS_DISABLE": .campaignStatusDisable
            case "CAMPAIGN_STATUS_ENABLE": .campaignStatusEnable
            case "CAMPAIGN_STATUS_IDENTITY_USED_BY_GMV_MAX_AD": .campaignStatusIdentityUsedByGmvMaxAd
            case "CAMPAIGN_STATUS_IDENTITY_USED_BY_LIVE_GMV_MAX": .campaignStatusIdentityUsedByLiveGmvMax
            case "CAMPAIGN_STATUS_LIVE_GMV_MAX_AUTHORIZATION_CANCEL": .campaignStatusLiveGmvMaxAuthorizationCancel
            case "CAMPAIGN_STATUS_NOT_DELETE": .campaignStatusNotDelete
            case "CAMPAIGN_STATUS_PRODUCT_GMV_MAX_AUTHORIZATION_CANCEL": .campaignStatusProductGmvMaxAuthorizationCancel
            case "CAMPAIGN_STATUS_PRODUCT_UNAVAILABLE": .campaignStatusProductUnavailable
            case "CAMPAIGN_STATUS_PRODUCT_USED_BY_PRODUCT_GMV_MAX": .campaignStatusProductUsedByProductGmvMax
            case "CAMPAIGN_STATUS_REVIEW_DISAPPROVED": .campaignStatusReviewDisapproved
            case "CAMPAIGN_STATUS_TIKTOK_SHOP_UNAVAILABLE": .campaignStatusTiktokShopUnavailable
            case "CAMPAIGN_STATUS_TTS_TT_ASSET_UNAVAILABLE": .campaignStatusTtsTtAssetUnavailable
            case "CAMPAIGN_STATUS_TTS_TT_IDENTITY_UNAVAILABLE": .campaignStatusTtsTtIdentityUnavailable
            case "STATUS_DELETE": .statusDelete
            case "STATUS_DELIVERY_OK": .statusDeliveryOk
            case "STATUS_DISABLE": .statusDisable
            case "STATUS_NOT_DELIVERY": .statusNotDelivery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advertiserAccountPunish: "ADVERTISER_ACCOUNT_PUNISH"
        case .advertiserContractPending: "ADVERTISER_CONTRACT_PENDING"
        case .campaignStatusAdvertiserAudit: "CAMPAIGN_STATUS_ADVERTISER_AUDIT"
        case .campaignStatusAdvertiserAuditDeny: "CAMPAIGN_STATUS_ADVERTISER_AUDIT_DENY"
        case .campaignStatusAdUnavailable: "CAMPAIGN_STATUS_AD_UNAVAILABLE"
        case .campaignStatusAll: "CAMPAIGN_STATUS_ALL"
        case .campaignStatusAwaitingRelease: "CAMPAIGN_STATUS_AWAITING_RELEASE"
        case .campaignStatusBudgetExceed: "CAMPAIGN_STATUS_BUDGET_EXCEED"
        case .campaignStatusDelete: "CAMPAIGN_STATUS_DELETE"
        case .campaignStatusDisable: "CAMPAIGN_STATUS_DISABLE"
        case .campaignStatusEnable: "CAMPAIGN_STATUS_ENABLE"
        case .campaignStatusIdentityUsedByGmvMaxAd: "CAMPAIGN_STATUS_IDENTITY_USED_BY_GMV_MAX_AD"
        case .campaignStatusIdentityUsedByLiveGmvMax: "CAMPAIGN_STATUS_IDENTITY_USED_BY_LIVE_GMV_MAX"
        case .campaignStatusLiveGmvMaxAuthorizationCancel: "CAMPAIGN_STATUS_LIVE_GMV_MAX_AUTHORIZATION_CANCEL"
        case .campaignStatusNotDelete: "CAMPAIGN_STATUS_NOT_DELETE"
        case .campaignStatusProductGmvMaxAuthorizationCancel: "CAMPAIGN_STATUS_PRODUCT_GMV_MAX_AUTHORIZATION_CANCEL"
        case .campaignStatusProductUnavailable: "CAMPAIGN_STATUS_PRODUCT_UNAVAILABLE"
        case .campaignStatusProductUsedByProductGmvMax: "CAMPAIGN_STATUS_PRODUCT_USED_BY_PRODUCT_GMV_MAX"
        case .campaignStatusReviewDisapproved: "CAMPAIGN_STATUS_REVIEW_DISAPPROVED"
        case .campaignStatusTiktokShopUnavailable: "CAMPAIGN_STATUS_TIKTOK_SHOP_UNAVAILABLE"
        case .campaignStatusTtsTtAssetUnavailable: "CAMPAIGN_STATUS_TTS_TT_ASSET_UNAVAILABLE"
        case .campaignStatusTtsTtIdentityUnavailable: "CAMPAIGN_STATUS_TTS_TT_IDENTITY_UNAVAILABLE"
        case .statusDelete: "STATUS_DELETE"
        case .statusDeliveryOk: "STATUS_DELIVERY_OK"
        case .statusDisable: "STATUS_DISABLE"
        case .statusNotDelivery: "STATUS_NOT_DELIVERY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering {
    public enum ObjectiveType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appPromotion
        case leadGeneration
        case webConversions
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering {
    public enum PrimaryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case statusAll
        case statusDelete
        case statusDeliveryOk
        case statusDisable
        case statusNotDelete
        case statusNotDelivery
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering {
    public enum SecondaryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advertiserAccountPunish
        case advertiserContractPending
        case campaignStatusAdvertiserAudit
        case campaignStatusAdvertiserAuditDeny
        case campaignStatusAdUnavailable
        case campaignStatusAll
        case campaignStatusAwaitingRelease
        case campaignStatusBudgetExceed
        case campaignStatusDelete
        case campaignStatusDisable
        case campaignStatusEnable
        case campaignStatusIdentityUsedByGmvMaxAd
        case campaignStatusIdentityUsedByLiveGmvMax
        case campaignStatusLiveGmvMaxAuthorizationCancel
        case campaignStatusNotDelete
        case campaignStatusProductGmvMaxAuthorizationCancel
        case campaignStatusProductUnavailable
        case campaignStatusProductUsedByProductGmvMax
        case campaignStatusReviewDisapproved
        case campaignStatusTiktokShopUnavailable
        case campaignStatusTtsTtAssetUnavailable
        case campaignStatusTtsTtIdentityUnavailable
        case statusDelete
        case statusDeliveryOk
        case statusDisable
        case statusNotDelivery
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var campaignIds: [String]?
        public var campaignName: String?
        public var creationFilterEndTime: String?
        public var creationFilterStartTime: String?
        public var objectiveType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering.ObjectiveType?
        public var primaryStatus: TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering.PrimaryStatus?
        public var secondaryStatus: TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering.SecondaryStatus?

        public init(
            campaignIds: [String]? = nil,
            campaignName: String? = nil,
            creationFilterEndTime: String? = nil,
            creationFilterStartTime: String? = nil,
            objectiveType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering.ObjectiveType? = nil,
            primaryStatus: TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering.PrimaryStatus? = nil,
            secondaryStatus: TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering.SecondaryStatus? = nil
        ) {
            self.campaignIds = campaignIds
            self.campaignName = campaignName
            self.creationFilterEndTime = creationFilterEndTime
            self.creationFilterStartTime = creationFilterStartTime
            self.objectiveType = objectiveType
            self.primaryStatus = primaryStatus
            self.secondaryStatus = secondaryStatus
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Get {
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

extension TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advertiserId: JSON?
        public var appId: JSON?
        public var appPromotionType: JSON?
        public var budget: JSON?
        public var budgetMode: JSON?
        public var budgetOptimizeOn: JSON?
        public var campaignAppProfilePageState: JSON?
        public var campaignId: JSON?
        public var campaignName: JSON?
        public var campaignType: JSON?
        public var catalogEnabled: JSON?
        public var catalogType: JSON?
        public var createTime: JSON?
        public var disableSkanCampaign: JSON?
        public var isAdvancedDedicatedCampaign: JSON?
        public var isPromotionalCampaign: JSON?
        public var modifyTime: JSON?
        public var objectiveType: JSON?
        public var operationStatus: JSON?
        public var poNumber: JSON?
        public var postbackWindowMode: JSON?
        public var salesDestination: JSON?
        public var secondaryStatus: JSON?
        public var smartPlusAdgroupMode: JSON?
        public var specialIndustries: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            advertiserId: JSON? = nil,
            appId: JSON? = nil,
            appPromotionType: JSON? = nil,
            budget: JSON? = nil,
            budgetMode: JSON? = nil,
            budgetOptimizeOn: JSON? = nil,
            campaignAppProfilePageState: JSON? = nil,
            campaignId: JSON? = nil,
            campaignName: JSON? = nil,
            campaignType: JSON? = nil,
            catalogEnabled: JSON? = nil,
            catalogType: JSON? = nil,
            createTime: JSON? = nil,
            disableSkanCampaign: JSON? = nil,
            isAdvancedDedicatedCampaign: JSON? = nil,
            isPromotionalCampaign: JSON? = nil,
            modifyTime: JSON? = nil,
            objectiveType: JSON? = nil,
            operationStatus: JSON? = nil,
            poNumber: JSON? = nil,
            postbackWindowMode: JSON? = nil,
            salesDestination: JSON? = nil,
            secondaryStatus: JSON? = nil,
            smartPlusAdgroupMode: JSON? = nil,
            specialIndustries: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.advertiserId = advertiserId
            self.appId = appId
            self.appPromotionType = appPromotionType
            self.budget = budget
            self.budgetMode = budgetMode
            self.budgetOptimizeOn = budgetOptimizeOn
            self.campaignAppProfilePageState = campaignAppProfilePageState
            self.campaignId = campaignId
            self.campaignName = campaignName
            self.campaignType = campaignType
            self.catalogEnabled = catalogEnabled
            self.catalogType = catalogType
            self.createTime = createTime
            self.disableSkanCampaign = disableSkanCampaign
            self.isAdvancedDedicatedCampaign = isAdvancedDedicatedCampaign
            self.isPromotionalCampaign = isPromotionalCampaign
            self.modifyTime = modifyTime
            self.objectiveType = objectiveType
            self.operationStatus = operationStatus
            self.poNumber = poNumber
            self.postbackWindowMode = postbackWindowMode
            self.salesDestination = salesDestination
            self.secondaryStatus = secondaryStatus
            self.smartPlusAdgroupMode = smartPlusAdgroupMode
            self.specialIndustries = specialIndustries
            self.additional = additional
        }
    }
}
