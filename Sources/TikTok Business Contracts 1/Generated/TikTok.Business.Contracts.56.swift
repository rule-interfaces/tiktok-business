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

extension TikTokBusinessContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tool: Tool.Interface, Sendable {
        public protocol Interface {
            var diagnosis: TikTokBusinessContracts1.Tool.Diagnosis { get }
            var interestKeyword: TikTokBusinessContracts1.Tool.InterestKeyword { get }
            var targetingCategory: TikTokBusinessContracts1.Tool.TargetingCategory { get }
            var bid: TikTokBusinessContracts1.Tool.Bid { get }
            var brandSafety: TikTokBusinessContracts1.Tool.BrandSafety { get }
            var contextualTag: TikTokBusinessContracts1.Tool.ContextualTag { get }
            var hashtag: TikTokBusinessContracts1.Tool.Hashtag { get }
            var targeting: TikTokBusinessContracts1.Tool.Targeting { get }
            func deviceModel(_ query: TikTokBusinessContracts1.Tool.Request.DeviceModelQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.DeviceModel
            func interestCategory(_ query: TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.InterestCategory
            func language(_ query: TikTokBusinessContracts1.Tool.Request.LanguageQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.Language
            func region(_ query: TikTokBusinessContracts1.Tool.Request.RegionQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.Region
            func actionCategory(_ query: TikTokBusinessContracts1.Tool.Request.ActionCategoryQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.ActionCategory
            func carrier(_ query: TikTokBusinessContracts1.Tool.Request.CarrierQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.Carrier
            func openUrl(_ query: TikTokBusinessContracts1.Tool.Request.OpenUrlQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.OpenUrl
            func osVersion(_ query: TikTokBusinessContracts1.Tool.Request.OsVersionQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.OsVersion
            func phoneRegionCode(_ query: TikTokBusinessContracts1.Tool.Request.PhoneRegionCodeQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.PhoneRegionCode
            func timezone(_ query: TikTokBusinessContracts1.Tool.Request.TimezoneQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.Timezone
            func urlValidate(_ query: TikTokBusinessContracts1.Tool.Request.UrlValidateQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.UrlValidate
            func vboStatus(_ query: TikTokBusinessContracts1.Tool.Request.VboStatusQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.VboStatus
        }
    }
}

extension TikTokBusinessContracts1.Tool: HTTP.Interface {}

extension TikTokBusinessContracts1.Tool.DeviceModel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/device_model"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.DeviceModelQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.DeviceModel.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.DeviceModel.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.InterestCategory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/interest_category"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.InterestCategory.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.InterestCategory.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Language: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/language"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.LanguageQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.Language.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.Language.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Region: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/region"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.RegionQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.Region.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.Region.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.ActionCategory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/action_category"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.ActionCategoryQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.ActionCategory.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.ActionCategory.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Carrier: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/carrier"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.CarrierQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.Carrier.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.Carrier.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.OpenUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/open_url"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.OpenUrlQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.OpenUrl.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.OpenUrl.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.OsVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/os_version"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.OsVersionQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.OsVersion.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.OsVersion.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.PhoneRegionCode: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/phone_region_code"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.PhoneRegionCodeQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.PhoneRegionCode.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.PhoneRegionCode.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Timezone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/timezone"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.TimezoneQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.Timezone.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.Timezone.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.UrlValidate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/url_validate"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.UrlValidateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.UrlValidate.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.UrlValidate.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.VboStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/vbo_status"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Request.VboStatusQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Reply.VboStatus.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Reply.VboStatus.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool {
    public enum Request {}
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeviceModelQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String

        public init(advertiserId: String) {
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InterestCategoryQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var version: Int64?
        public var placements: JSON.Text<[String]>?
        public var specialIndustries: JSON.Text<[TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery.SpecialIndustries]>?
        public var language: TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery.Language?

        public init(
            advertiserId: String,
            version: Int64? = nil,
            placements: JSON.Text<[String]>? = nil,
            specialIndustries: JSON.Text<[TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery.SpecialIndustries]>? = nil,
            language: TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery.Language? = nil
        ) {
            self.advertiserId = advertiserId
            self.version = version
            self.placements = placements
            self.specialIndustries = specialIndustries
            self.language = language
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct LanguageQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String

        public init(advertiserId: String) {
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RegionQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var placements: JSON.Text<[String]>
        public var objectiveType: String
        public var promotionTargetType: TikTokBusinessContracts1.Tool.Request.RegionQuery.PromotionTargetType?
        public var operatingSystem: TikTokBusinessContracts1.Tool.Request.RegionQuery.OperatingSystem?
        public var brandSafetyType: String?
        public var brandSafetyPartner: TikTokBusinessContracts1.Tool.Request.RegionQuery.BrandSafetyPartner?
        public var levelRange: TikTokBusinessContracts1.Tool.Request.RegionQuery.LevelRange?
        public var rfCampaignType: TikTokBusinessContracts1.Tool.Request.RegionQuery.RfCampaignType?

        public init(
            advertiserId: String,
            placements: JSON.Text<[String]>,
            objectiveType: String,
            promotionTargetType: TikTokBusinessContracts1.Tool.Request.RegionQuery.PromotionTargetType? = nil,
            operatingSystem: TikTokBusinessContracts1.Tool.Request.RegionQuery.OperatingSystem? = nil,
            brandSafetyType: String? = nil,
            brandSafetyPartner: TikTokBusinessContracts1.Tool.Request.RegionQuery.BrandSafetyPartner? = nil,
            levelRange: TikTokBusinessContracts1.Tool.Request.RegionQuery.LevelRange? = nil,
            rfCampaignType: TikTokBusinessContracts1.Tool.Request.RegionQuery.RfCampaignType? = nil
        ) {
            self.advertiserId = advertiserId
            self.placements = placements
            self.objectiveType = objectiveType
            self.promotionTargetType = promotionTargetType
            self.operatingSystem = operatingSystem
            self.brandSafetyType = brandSafetyType
            self.brandSafetyPartner = brandSafetyPartner
            self.levelRange = levelRange
            self.rfCampaignType = rfCampaignType
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ActionCategoryQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var specialIndustries: JSON.Text<[TikTokBusinessContracts1.Tool.Request.ActionCategoryQuery.SpecialIndustries]>?
        public var language: String?

        public init(advertiserId: String, specialIndustries: JSON.Text<[TikTokBusinessContracts1.Tool.Request.ActionCategoryQuery.SpecialIndustries]>? = nil, language: String? = nil) {
            self.advertiserId = advertiserId
            self.specialIndustries = specialIndustries
            self.language = language
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CarrierQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String

        public init(advertiserId: String) {
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OpenUrlQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var url: String
        public var urlType: String

        public init(advertiserId: String, url: String, urlType: String) {
            self.advertiserId = advertiserId
            self.url = url
            self.urlType = urlType
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OsVersionQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var osType: TikTokBusinessContracts1.Tool.Request.OsVersionQuery.OsType

        public init(advertiserId: String, osType: TikTokBusinessContracts1.Tool.Request.OsVersionQuery.OsType) {
            self.advertiserId = advertiserId
            self.osType = osType
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PhoneRegionCodeQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String

        public init(advertiserId: String) {
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TimezoneQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String

        public init(advertiserId: String) {
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UrlValidateQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var url: String

        public init(advertiserId: String, url: String) {
            self.advertiserId = advertiserId
            self.url = url
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct VboStatusQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var objectiveType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.ObjectiveType
        public var promotionType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.PromotionType
        public var placements: JSON.Text<[TikTokBusinessContracts1.Tool.Request.VboStatusQuery.Placements]>
        public var pixelId: String?
        public var appId: String?
        public var optimizationEvent: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.OptimizationEvent?
        public var ios14QuotaType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.Ios14QuotaType?
        public var appPromotionType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.AppPromotionType?
        public var storeId: String?
        public var campaignAppProfilePageState: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.CampaignAppProfilePageState?
        public var isSmartPerformanceCampaign: Bool?
        public var budgetOptimizeOn: Bool?
        public var campaignType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.CampaignType?
        public var isAdvancedDedicatedCampaign: Bool?
        public var disableSkanCampaign: Bool?
        public var bidAlignType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.BidAlignType?

        public init(
            advertiserId: String,
            objectiveType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.ObjectiveType,
            promotionType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.PromotionType,
            placements: JSON.Text<[TikTokBusinessContracts1.Tool.Request.VboStatusQuery.Placements]>,
            pixelId: String? = nil,
            appId: String? = nil,
            optimizationEvent: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.OptimizationEvent? = nil,
            ios14QuotaType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.Ios14QuotaType? = nil,
            appPromotionType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.AppPromotionType? = nil,
            storeId: String? = nil,
            campaignAppProfilePageState: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.CampaignAppProfilePageState? = nil,
            isSmartPerformanceCampaign: Bool? = nil,
            budgetOptimizeOn: Bool? = nil,
            campaignType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.CampaignType? = nil,
            isAdvancedDedicatedCampaign: Bool? = nil,
            disableSkanCampaign: Bool? = nil,
            bidAlignType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.BidAlignType? = nil
        ) {
            self.advertiserId = advertiserId
            self.objectiveType = objectiveType
            self.promotionType = promotionType
            self.placements = placements
            self.pixelId = pixelId
            self.appId = appId
            self.optimizationEvent = optimizationEvent
            self.ios14QuotaType = ios14QuotaType
            self.appPromotionType = appPromotionType
            self.storeId = storeId
            self.campaignAppProfilePageState = campaignAppProfilePageState
            self.isSmartPerformanceCampaign = isSmartPerformanceCampaign
            self.budgetOptimizeOn = budgetOptimizeOn
            self.campaignType = campaignType
            self.isAdvancedDedicatedCampaign = isAdvancedDedicatedCampaign
            self.disableSkanCampaign = disableSkanCampaign
            self.bidAlignType = bidAlignType
        }
    }
}

extension TikTokBusinessContracts1.Tool {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceModel: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterestCategory: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Language: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Region: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionCategory: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Reply.ActionCategory.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Reply.ActionCategory.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Carrier: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Reply.Carrier.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Reply.Carrier.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenUrl: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Reply.OpenUrl.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Reply.OpenUrl.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OsVersion: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Reply.OsVersion.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Reply.OsVersion.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneRegionCode: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Reply.PhoneRegionCode.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Reply.PhoneRegionCode.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timezone: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Reply.Timezone.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Reply.Timezone.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlValidate: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Reply.UrlValidate.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Reply.UrlValidate.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VboStatus: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Reply.VboStatus.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Reply.VboStatus.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery.SpecialIndustries {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HOUSING": .housing
            case "EMPLOYMENT": .employment
            case "CREDIT": .credit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .housing: "HOUSING"
        case .employment: "EMPLOYMENT"
        case .credit: "CREDIT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery.Language {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery {
    public enum SpecialIndustries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case housing
        case employment
        case credit
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery {
    public enum Language: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case en
        case zh
        case ja
        case de
        case es
        case fr
        case id
        case it
        case ko
        case ru
        case th
        case tr
        case vi
        case ar
        case pt
        case ms
    }
}

extension TikTokBusinessContracts1.Tool.Request.RegionQuery.PromotionTargetType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.RegionQuery.OperatingSystem {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.RegionQuery.BrandSafetyPartner {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.RegionQuery.LevelRange {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.RegionQuery.RfCampaignType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.RegionQuery {
    public enum PromotionTargetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case instantPage = "INSTANT_PAGE"
        case externalWebsite = "EXTERNAL_WEBSITE"
    }
}

extension TikTokBusinessContracts1.Tool.Request.RegionQuery {
    public enum OperatingSystem: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case android = "ANDROID"
        case ios = "IOS"
    }
}

extension TikTokBusinessContracts1.Tool.Request.RegionQuery {
    public enum BrandSafetyPartner: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ias = "IAS"
        case openSlate = "OPEN_SLATE"
    }
}

extension TikTokBusinessContracts1.Tool.Request.RegionQuery {
    public enum LevelRange: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case toCountry = "TO_COUNTRY"
        case toProvince = "TO_PROVINCE"
        case toCity = "TO_CITY"
        case toDistrict = "TO_DISTRICT"
    }
}

extension TikTokBusinessContracts1.Tool.Request.RegionQuery {
    public enum RfCampaignType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard = "STANDARD"
        case pulse = "PULSE"
    }
}

extension TikTokBusinessContracts1.Tool.Request.ActionCategoryQuery.SpecialIndustries {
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

extension TikTokBusinessContracts1.Tool.Request.ActionCategoryQuery {
    public enum SpecialIndustries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case employment
        case housing
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Reply.ActionCategory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actionCategories: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(actionCategories: JSON? = nil, additional: [String: JSON] = [:]) {
            self.actionCategories = actionCategories
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply.Carrier {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var countries: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(countries: JSON? = nil, additional: [String: JSON] = [:]) {
            self.countries = countries
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply.OpenUrl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var openUrl: JSON?
        public var supportedRegions: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(openUrl: JSON? = nil, supportedRegions: JSON? = nil, additional: [String: JSON] = [:]) {
            self.openUrl = openUrl
            self.supportedRegions = supportedRegions
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request.OsVersionQuery.OsType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.OsVersionQuery {
    public enum OsType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case android = "ANDROID"
        case ios = "IOS"
    }
}

extension TikTokBusinessContracts1.Tool.Reply.OsVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var osVersions: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(osVersions: JSON? = nil, additional: [String: JSON] = [:]) {
            self.osVersions = osVersions
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply.PhoneRegionCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var phoneRegionCodeInfos: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(phoneRegionCodeInfos: JSON? = nil, additional: [String: JSON] = [:]) {
            self.phoneRegionCodeInfos = phoneRegionCodeInfos
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply.Timezone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var timezones: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(timezones: JSON? = nil, additional: [String: JSON] = [:]) {
            self.timezones = timezones
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.Reply.UrlValidate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var urlInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(urlInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.urlInfo = urlInfo
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery.ObjectiveType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery.PromotionType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery.Placements {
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

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery.OptimizationEvent {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery.Ios14QuotaType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery.AppPromotionType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery.CampaignAppProfilePageState {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery.CampaignType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery.BidAlignType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery {
    public enum ObjectiveType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noneType = "NONE_TYPE"
        case reach = "REACH"
        case traffic = "TRAFFIC"
        case appInstall = "APP_INSTALL"
        case videoViews = "VIDEO_VIEWS"
        case conversions = "CONVERSIONS"
        case catalogSales = "CATALOG_SALES"
        case leadGeneration = "LEAD_GENERATION"
        case engagement = "ENGAGEMENT"
        case rfReach = "RF_REACH"
        case rfVideoView = "RF_VIDEO_VIEW"
        case rfTraffic = "RF_TRAFFIC"
        case rfEngagement = "RF_ENGAGEMENT"
        case rfAppInstall = "RF_APP_INSTALL"
        case productSales = "PRODUCT_SALES"
        case appPromotion = "APP_PROMOTION"
        case webConversions = "WEB_CONVERSIONS"
        case topviewReach = "TOPVIEW_REACH"
        case estAd = "EST_AD"
        case ssHtcAd = "SS_HTC_AD"
    }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery {
    public enum PromotionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appAndroid = "APP_ANDROID"
        case appIos = "APP_IOS"
        case game = "GAME"
        case leadGeneration = "LEAD_GENERATION"
        case leadGenClickToCall = "LEAD_GEN_CLICK_TO_CALL"
        case leadGenClickToSocialMediaAppMessage = "LEAD_GEN_CLICK_TO_SOCIAL_MEDIA_APP_MESSAGE"
        case leadGenClickToTtDirectMessage = "LEAD_GEN_CLICK_TO_TT_DIRECT_MESSAGE"
        case liveShopping = "LIVE_SHOPPING"
        case miniApp = "MINI_APP"
        case productShopping = "PRODUCT_SHOPPING"
        case tiktokShop = "TIKTOK_SHOP"
        case videoShopping = "VIDEO_SHOPPING"
        case website = "WEBSITE"
        case websiteOrDisplay = "WEBSITE_OR_DISPLAY"
    }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery {
    public enum Placements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case placementGlobalAppBundle
        case placementPangle
        case placementTiktok
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery {
    public enum OptimizationEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case activePay = "ACTIVE_PAY"
        case activeRegister = "ACTIVE_REGISTER"
        case addBookshelf = "ADD_BOOKSHELF"
        case addPaymentInfo = "ADD_PAYMENT_INFO"
        case addToWishlist = "ADD_TO_WISHLIST"
        case anchorClick = "ANCHOR_CLICK"
        case appletDeal = "APPLET_DEAL"
        case appointmentDownloadButton = "APPOINTMENT_DOWNLOAD_BUTTON"
        case ascriptionPhone = "ASCRIPTION_PHONE"
        case authorization = "AUTHORIZATION"
        case bankcardInformation = "BANKCARD_INFORMATION"
        case boost = "BOOST"
        case button = "BUTTON"
        case certificationInformation = "CERTIFICATION_INFORMATION"
        case clickCallDy = "CLICK_CALL_DY"
        case clickDownload = "CLICK_DOWNLOAD"
        case clickLandingPage = "CLICK_LANDING_PAGE"
        case clickShopwinDow = "CLICK_SHOPWINDow"
        case clickWebsite = "CLICK_WEBSITE"
        case clueConfirm = "CLUE_CONFIRM"
        case clueHighIntention = "CLUE_HIGH_INTENTION"
        case clueInterflow = "CLUE_INTERFLOW"
        case cluePaySucceed = "CLUE_PAY_SUCCEED"
        case commentAction = "COMMENT_ACTION"
        case commodityClick = "COMMODITY_CLICK"
        case completeTutorial = "COMPLETE_TUTORIAL"
        case consult = "CONSULT"
        case consultClue = "CONSULT_CLUE"
        case consultEffective = "CONSULT_EFFECTIVE"
        case conversionLeads = "CONVERSION_LEADS"
        case coupon = "COUPON"
        case createGamerole = "CREATE_GAMEROLE"
        case customerEffective = "CUSTOMER_EFFECTIVE"
        case deepPurchase = "DEEP_PURCHASE"
        case destinationVisit = "DESTINATION_VISIT"
        case dialback = "DIALBACK"
        case dialbackConfirm = "DIALBACK_CONFIRM"
        case dialbackConnect = "DIALBACK_CONNECT"
        case downloadButton = "DOWNLOAD_BUTTON"
        case downloadDetail = "DOWNLOAD_DETAIL"
        case downloadFinish = "DOWNLOAD_FINISH"
        case downloadStart = "DOWNLOAD_START"
        case ecClickBuy = "EC_CLICK_BUY"
        case ecClickProduct = "EC_CLICK_PRODUCT"
        case ecConfrimDeal = "EC_CONFRIM_DEAL"
        case ecLiveCart = "EC_LIVE_CART"
        case ecLiveClickProductAction = "EC_LIVE_CLICK_PRODUCT_ACTION"
        case ecLiveCommentAction = "EC_LIVE_COMMENT_ACTION"
        case ecLiveEnterAction = "EC_LIVE_ENTER_ACTION"
        case ecLiveFollowAction = "EC_LIVE_FOLLOW_ACTION"
        case ecLiveGiftAction = "EC_LIVE_GIFT_ACTION"
        case ecLiveNativeAction = "EC_LIVE_NATIVE_ACTION"
        case ecLiveOrder = "EC_LIVE_ORDER"
        case ecLiveRedirectToStoreAction = "EC_LIVE_REDIRECT_TO_STORE_ACTION"
        case ecLiveSlidecartClickAction = "EC_LIVE_SLIDECART_CLICK_ACTION"
        case ecSubmitOrder = "EC_SUBMIT_ORDER"
        case effectiveCopy = "EFFECTIVE_COPY"
        case engagedView = "ENGAGED_VIEW"
        case engagedViewFifteen = "ENGAGED_VIEW_FIFTEEN"
        case enterHomepage = "ENTER_HOMEPAGE"
        case feedLiveHomepage = "FEED_LIVE_HOMEPAGE"
        case followAction = "FOLLOW_ACTION"
        case followLiveEnter = "FOLLOW_LIVE_ENTER"
        case followVideoPlayFinish = "FOLLOW_VIDEO_PLAY_FINISH"
        case form = "FORM"
        case formAnswer = "FORM_ANSWER"
        case formButton = "FORM_BUTTON"
        case formConnect = "FORM_CONNECT"
        case formDeep = "FORM_DEEP"
        case formDetail = "FORM_DETAIL"
        case gameAddiction = "GAME_ADDICTION"
        case highvalueClue = "HIGHVALUE_CLUE"
        case idcardInformation = "IDCARD_INFORMATION"
        case impressionLevelAdRevenue = "IMPRESSION_LEVEL_AD_REVENUE"
        case initiateOrder = "INITIATE_ORDER"
        case installFinish = "INSTALL_FINISH"
        case intentionClue = "INTENTION_CLUE"
        case invalidClue = "INVALID_CLUE"
        case inAppAdClick = "IN_APP_AD_CLICK"
        case inAppAdImpr = "IN_APP_AD_IMPR"
        case inAppCart = "IN_APP_CART"
        case inAppDetailUv = "IN_APP_DETAIL_UV"
        case inAppOrder = "IN_APP_ORDER"
        case inAppPay = "IN_APP_PAY"
        case inAppUv = "IN_APP_UV"
        case landingPageView = "LANDING_PAGE_VIEW"
        case launchApp = "LAUNCH_APP"
        case likeAction = "LIKE_ACTION"
        case linkAction = "LINK_ACTION"
        case liveAppointment = "LIVE_APPOINTMENT"
        case liveCardClick = "LIVE_CARD_CLICK"
        case liveClickProductAction = "LIVE_CLICK_PRODUCT_ACTION"
        case liveCommentAction = "LIVE_COMMENT_ACTION"
        case liveEnterAction = "LIVE_ENTER_ACTION"
        case liveFollowAction = "LIVE_FOLLOW_ACTION"
        case liveGiftAction = "LIVE_GIFT_ACTION"
        case liveHomepage = "LIVE_HOMEPAGE"
        case liveJoinGroup = "LIVE_JOIN_GROUP"
        case liveNativeAction = "LIVE_NATIVE_ACTION"
        case liveRedirectToStoreAction = "LIVE_REDIRECT_TO_STORE_ACTION"
        case liveRoomAction = "LIVE_ROOM_ACTION"
        case liveSlidecartClickAction = "LIVE_SLIDECART_CLICK_ACTION"
        case liveStayTime = "LIVE_STAY_TIME"
        case liveSuccessorderAction = "LIVE_SUCCESSORDER_ACTION"
        case liveSucessorderPay = "LIVE_SUCESSORDER_PAY"
        case loan = "LOAN"
        case loanApply = "LOAN_APPLY"
        case loanCompletion = "LOAN_COMPLETION"
        case loanCredit = "LOAN_CREDIT"
        case locationAction = "LOCATION_ACTION"
        case login = "LOGIN"
        case loginAction = "LOGIN_ACTION"
        case longtermCustomer = "LONGTERM_CUSTOMER"
        case lottery = "LOTTERY"
        case ltRoi = "LT_ROI"
        case mapSearch = "MAP_SEARCH"
        case message = "MESSAGE"
        case messageAction = "MESSAGE_ACTION"
        case messageClick = "MESSAGE_CLICK"
        case messageJoinGroup = "MESSAGE_JOIN_GROUP"
        case messageSelfService = "MESSAGE_SELF_SERVICE"
        case messageSend = "MESSAGE_SEND"
        case multiple = "MULTIPLE"
        case multiNativeAction = "MULTI_NATIVE_ACTION"
        case nativeAction = "NATIVE_ACTION"
        case navBar = "NAV_BAR"
        case newFollowAction = "NEW_FOLLOW_ACTION"
        case nextDayOpen = "NEXT_DAY_OPEN"
        case novelChapter = "NOVEL_CHAPTER"
        case onWebCart = "ON_WEB_CART"
        case onWebDetail = "ON_WEB_DETAIL"
        case onWebOrder = "ON_WEB_ORDER"
        case onWebRegister = "ON_WEB_REGISTER"
        case other = "OTHER"
        case otoPay = "OTO_PAY"
        case otoStayTime = "OTO_STAY_TIME"
        case pageView = "PAGE_VIEW"
        case pageVisit = "PAGE_VISIT"
        case paidClue = "PAID_CLUE"
        case payAction = "PAY_ACTION"
        case payRoi = "PAY_ROI"
        case personalInformation = "PERSONAL_INFORMATION"
        case phone = "PHONE"
        case phoneButton = "PHONE_BUTTON"
        case phoneConfirm = "PHONE_CONFIRM"
        case phoneConnect = "PHONE_CONNECT"
        case phoneDetail = "PHONE_DETAIL"
        case phoneEffective = "PHONE_EFFECTIVE"
        case preferredLead = "PREFERRED_LEAD"
        case premiumPayment = "PREMIUM_PAYMENT"
        case preLoanCredit = "PRE_LOAN_CREDIT"
        case purchaseOfGoods = "PURCHASE_OF_GOODS"
        case qq = "QQ"
        case rate = "RATE"
        case readingTime = "READING_TIME"
        case redirect = "REDIRECT"
        case redirectToShop = "REDIRECT_TO_SHOP"
        case redirectToStore = "REDIRECT_TO_STORE"
        case registerAction = "REGISTER_ACTION"
        case reservation = "RESERVATION"
        case rss = "RSS"
        case salesLead = "SALES_LEAD"
        case search = "SEARCH"
        case sevenDayOpen = "SEVEN_DAY_OPEN"
        case shareAction = "SHARE_ACTION"
        case shopping = "SHOPPING"
        case shoppingAction = "SHOPPING_ACTION"
        case shoppingCart = "SHOPPING_CART"
        case startTrial = "START_TRIAL"
        case stayTime = "STAY_TIME"
        case subscribe = "SUBSCRIBE"
        case successorderAction = "SUCCESSORDER_ACTION"
        case successorderPay = "SUCCESSORDER_PAY"
        case ugEffectiveAction = "UG_EFFECTIVE_ACTION"
        case ugEffectiveDeal = "UG_EFFECTIVE_DEAL"
        case ugEffectiveShare = "UG_EFFECTIVE_SHARE"
        case ugEffectiveSpeech = "UG_EFFECTIVE_SPEECH"
        case ugRoi = "UG_ROI"
        case unlockAchievement = "UNLOCK_ACHIEVEMENT"
        case updateLevel = "UPDATE_LEVEL"
        case view = "VIEW"
        case vote = "VOTE"
        case xpath = "XPATH"
    }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery {
    public enum Ios14QuotaType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case occupied = "OCCUPIED"
        case unoccupied = "UNOCCUPIED"
    }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery {
    public enum AppPromotionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appInstall = "APP_INSTALL"
        case appPreregistration = "APP_PREREGISTRATION"
        case appRetargeting = "APP_RETARGETING"
        case paidContent = "PAID_CONTENT"
        case unset = "UNSET"
    }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery {
    public enum CampaignAppProfilePageState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invalid = "INVALID"
        case off = "OFF"
        case on = "ON"
        case unset = "UNSET"
    }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery {
    public enum CampaignType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ios14Campaign = "IOS14_CAMPAIGN"
        case regularCampaign = "REGULAR_CAMPAIGN"
    }
}

extension TikTokBusinessContracts1.Tool.Request.VboStatusQuery {
    public enum BidAlignType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case san = "SAN"
        case skan = "SKAN"
    }
}

extension TikTokBusinessContracts1.Tool.Reply.VboStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var highestValueStatusDay0: JSON?
        public var highestValueStatusDay7: JSON?
        public var roasStatusDay0: JSON?
        public var roasStatusDay7: JSON?
        public var voHighestValue: JSON?
        public var voIaaHighestValue: JSON?
        public var voIaaHighestValueZeroDay: JSON?
        public var voIaaMinRoas: JSON?
        public var voIaaMinRoasZeroDay: JSON?
        public var voMin: JSON?
        public var voMinRoas: JSON?
        public var voStatus: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            highestValueStatusDay0: JSON? = nil,
            highestValueStatusDay7: JSON? = nil,
            roasStatusDay0: JSON? = nil,
            roasStatusDay7: JSON? = nil,
            voHighestValue: JSON? = nil,
            voIaaHighestValue: JSON? = nil,
            voIaaHighestValueZeroDay: JSON? = nil,
            voIaaMinRoas: JSON? = nil,
            voIaaMinRoasZeroDay: JSON? = nil,
            voMin: JSON? = nil,
            voMinRoas: JSON? = nil,
            voStatus: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.highestValueStatusDay0 = highestValueStatusDay0
            self.highestValueStatusDay7 = highestValueStatusDay7
            self.roasStatusDay0 = roasStatusDay0
            self.roasStatusDay7 = roasStatusDay7
            self.voHighestValue = voHighestValue
            self.voIaaHighestValue = voIaaHighestValue
            self.voIaaHighestValueZeroDay = voIaaHighestValueZeroDay
            self.voIaaMinRoas = voIaaMinRoas
            self.voIaaMinRoasZeroDay = voIaaMinRoasZeroDay
            self.voMin = voMin
            self.voMinRoas = voMinRoas
            self.voStatus = voStatus
            self.additional = additional
        }
    }
}
