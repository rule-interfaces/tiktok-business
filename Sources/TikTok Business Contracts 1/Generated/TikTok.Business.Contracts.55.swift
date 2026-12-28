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

extension TikTokBusinessContracts1.Tool {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Targeting: Targeting.Interface, Sendable {
        public protocol Interface {
            func info(_ request: TikTokBusinessContracts1.Tool.Targeting.Request.Info) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Targeting.Reply.Info
            func list(_ query: TikTokBusinessContracts1.Tool.Targeting.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Targeting.Reply.List
            func search(_ request: TikTokBusinessContracts1.Tool.Targeting.Request.Search) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Targeting.Reply.Search
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting: HTTP.Interface {}

extension TikTokBusinessContracts1.Tool.Targeting.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/tool/targeting/info"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Tool.Targeting.Request.Info.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Targeting.Reply.Info.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Targeting.Reply.Info.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/targeting/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.Targeting.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Targeting.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Targeting.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/tool/targeting/search"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Tool.Targeting.Request.Search.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.Targeting.Reply.Search.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.Targeting.Reply.Search.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.Targeting {
    public enum Request {}
}

extension TikTokBusinessContracts1.Tool.Targeting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var targetingIds: [String]
        public var brandSafetyPartner: TikTokBusinessContracts1.Tool.Targeting.Request.Info.BrandSafetyPartner?
        public var brandSafetyType: TikTokBusinessContracts1.Tool.Targeting.Request.Info.BrandSafetyType?
        public var objectiveType: TikTokBusinessContracts1.Tool.Targeting.Request.Info.ObjectiveType?
        public var operatingSystem: TikTokBusinessContracts1.Tool.Targeting.Request.Info.OperatingSystem?
        public var placements: [TikTokBusinessContracts1.Tool.Targeting.Request.Info.Placements]?
        public var promotionType: TikTokBusinessContracts1.Tool.Targeting.Request.Info.PromotionType?
        public var scene: TikTokBusinessContracts1.Tool.Targeting.Request.Info.Scene?

        public init(
            advertiserId: String,
            targetingIds: [String],
            brandSafetyPartner: TikTokBusinessContracts1.Tool.Targeting.Request.Info.BrandSafetyPartner? = nil,
            brandSafetyType: TikTokBusinessContracts1.Tool.Targeting.Request.Info.BrandSafetyType? = nil,
            objectiveType: TikTokBusinessContracts1.Tool.Targeting.Request.Info.ObjectiveType? = nil,
            operatingSystem: TikTokBusinessContracts1.Tool.Targeting.Request.Info.OperatingSystem? = nil,
            placements: [TikTokBusinessContracts1.Tool.Targeting.Request.Info.Placements]? = nil,
            promotionType: TikTokBusinessContracts1.Tool.Targeting.Request.Info.PromotionType? = nil,
            scene: TikTokBusinessContracts1.Tool.Targeting.Request.Info.Scene? = nil
        ) {
            self.advertiserId = advertiserId
            self.targetingIds = targetingIds
            self.brandSafetyPartner = brandSafetyPartner
            self.brandSafetyType = brandSafetyType
            self.objectiveType = objectiveType
            self.operatingSystem = operatingSystem
            self.placements = placements
            self.promotionType = promotionType
            self.scene = scene
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var locationIds: JSON.Text<[String]>
        public let scene: TikTokBusinessContracts1.Tool.Targeting.Request.ListQuery.Scene

        public init(advertiserId: String, locationIds: JSON.Text<[String]>) {
            self.advertiserId = advertiserId
            self.locationIds = locationIds
            self.scene = .isp
        }

        private init(advertiserId: String, locationIds: JSON.Text<[String]>, scene: TikTokBusinessContracts1.Tool.Targeting.Request.ListQuery.Scene) {
            self.advertiserId = advertiserId
            self.locationIds = locationIds
            self.scene = scene
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var keywords: [String]
        public var objectiveType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.ObjectiveType
        public var placements: [TikTokBusinessContracts1.Tool.Targeting.Request.Search.Placements]
        public var searchType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.SearchType
        public var brandSafetyPartner: TikTokBusinessContracts1.Tool.Targeting.Request.Search.BrandSafetyPartner?
        public var brandSafetyType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.BrandSafetyType?
        public var geoTypes: [TikTokBusinessContracts1.Tool.Targeting.Request.Search.GeoTypes]?
        public var operatingSystem: TikTokBusinessContracts1.Tool.Targeting.Request.Search.OperatingSystem?
        public var promotionType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.PromotionType?
        public var regionCodes: [String]?

        public init(
            advertiserId: String,
            keywords: [String],
            objectiveType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.ObjectiveType,
            placements: [TikTokBusinessContracts1.Tool.Targeting.Request.Search.Placements],
            searchType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.SearchType,
            brandSafetyPartner: TikTokBusinessContracts1.Tool.Targeting.Request.Search.BrandSafetyPartner? = nil,
            brandSafetyType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.BrandSafetyType? = nil,
            geoTypes: [TikTokBusinessContracts1.Tool.Targeting.Request.Search.GeoTypes]? = nil,
            operatingSystem: TikTokBusinessContracts1.Tool.Targeting.Request.Search.OperatingSystem? = nil,
            promotionType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.PromotionType? = nil,
            regionCodes: [String]? = nil
        ) {
            self.advertiserId = advertiserId
            self.keywords = keywords
            self.objectiveType = objectiveType
            self.placements = placements
            self.searchType = searchType
            self.brandSafetyPartner = brandSafetyPartner
            self.brandSafetyType = brandSafetyType
            self.geoTypes = geoTypes
            self.operatingSystem = operatingSystem
            self.promotionType = promotionType
            self.regionCodes = regionCodes
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Tool.Targeting.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Targeting.Reply.Info.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Targeting.Reply.Info.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Targeting.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Targeting.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.Targeting.Reply.Search.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.Targeting.Reply.Search.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info.BrandSafetyPartner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IAS": .ias
            case "OPEN_SLATE": .openSlate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ias: "IAS"
        case .openSlate: "OPEN_SLATE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info.BrandSafetyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPANDED_INVENTORY": .expandedInventory
            case "LIMITED_INVENTORY": .limitedInventory
            case "NO_BRAND_SAFETY": .noBrandSafety
            case "STANDARD_INVENTORY": .standardInventory
            case "THIRD_PARTY": .thirdParty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expandedInventory: "EXPANDED_INVENTORY"
        case .limitedInventory: "LIMITED_INVENTORY"
        case .noBrandSafety: "NO_BRAND_SAFETY"
        case .standardInventory: "STANDARD_INVENTORY"
        case .thirdParty: "THIRD_PARTY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info.ObjectiveType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE_TYPE": .noneType
            case "REACH": .reach
            case "TRAFFIC": .traffic
            case "APP_INSTALL": .appInstall
            case "VIDEO_VIEWS": .videoViews
            case "CONVERSIONS": .conversions
            case "CATALOG_SALES": .catalogSales
            case "LEAD_GENERATION": .leadGeneration
            case "ENGAGEMENT": .engagement
            case "RF_VIDEO_VIEW": .rfVideoView
            case "RF_TRAFFIC": .rfTraffic
            case "RF_ENGAGEMENT": .rfEngagement
            case "RF_APP_INSTALL": .rfAppInstall
            case "PRODUCT_SALES": .productSales
            case "APP_PROMOTION": .appPromotion
            case "WEB_CONVERSIONS": .webConversions
            case "TOPVIEW_REACH": .topviewReach
            case "EST_AD": .estAd
            case "SS_HTC_AD": .ssHtcAd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noneType: "NONE_TYPE"
        case .reach: "REACH"
        case .traffic: "TRAFFIC"
        case .appInstall: "APP_INSTALL"
        case .videoViews: "VIDEO_VIEWS"
        case .conversions: "CONVERSIONS"
        case .catalogSales: "CATALOG_SALES"
        case .leadGeneration: "LEAD_GENERATION"
        case .engagement: "ENGAGEMENT"
        case .rfVideoView: "RF_VIDEO_VIEW"
        case .rfTraffic: "RF_TRAFFIC"
        case .rfEngagement: "RF_ENGAGEMENT"
        case .rfAppInstall: "RF_APP_INSTALL"
        case .productSales: "PRODUCT_SALES"
        case .appPromotion: "APP_PROMOTION"
        case .webConversions: "WEB_CONVERSIONS"
        case .topviewReach: "TOPVIEW_REACH"
        case .estAd: "EST_AD"
        case .ssHtcAd: "SS_HTC_AD"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info.OperatingSystem {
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

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info.Placements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLACEMENT_GLOBAL_APP_BUNDLE": .placementGlobalAppBundle
            case "PLACEMENT_HELO": .placementHelo
            case "PLACEMENT_PANGLE": .placementPangle
            case "PLACEMENT_TIKTOK": .placementTiktok
            case "PLACEMENT_VIGO": .placementVigo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .placementGlobalAppBundle: "PLACEMENT_GLOBAL_APP_BUNDLE"
        case .placementHelo: "PLACEMENT_HELO"
        case .placementPangle: "PLACEMENT_PANGLE"
        case .placementTiktok: "PLACEMENT_TIKTOK"
        case .placementVigo: "PLACEMENT_VIGO"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info.PromotionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AEO_APK": .aeoApk
            case "APP_ANDROID": .appAndroid
            case "APP_IOS": .appIos
            case "LEAD_GENERATION": .leadGeneration
            case "LIVE_SHOPPING": .liveShopping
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
        case .liveShopping: "LIVE_SHOPPING"
        case .productShopping: "PRODUCT_SHOPPING"
        case .tiktokShop: "TIKTOK_SHOP"
        case .videoShopping: "VIDEO_SHOPPING"
        case .website: "WEBSITE"
        case .websiteOrDisplay: "WEBSITE_OR_DISPLAY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info.Scene {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GEO": .geo
            case "ISP": .isp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .geo: "GEO"
        case .isp: "ISP"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info {
    public enum BrandSafetyPartner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ias
        case openSlate
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info {
    public enum BrandSafetyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expandedInventory
        case limitedInventory
        case noBrandSafety
        case standardInventory
        case thirdParty
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info {
    public enum ObjectiveType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noneType
        case reach
        case traffic
        case appInstall
        case videoViews
        case conversions
        case catalogSales
        case leadGeneration
        case engagement
        case rfVideoView
        case rfTraffic
        case rfEngagement
        case rfAppInstall
        case productSales
        case appPromotion
        case webConversions
        case topviewReach
        case estAd
        case ssHtcAd
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info {
    public enum Placements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case placementGlobalAppBundle
        case placementHelo
        case placementPangle
        case placementTiktok
        case placementVigo
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info {
    public enum PromotionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeoApk
        case appAndroid
        case appIos
        case leadGeneration
        case liveShopping
        case productShopping
        case tiktokShop
        case videoShopping
        case website
        case websiteOrDisplay
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Info {
    public enum Scene: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case geo
        case isp
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Reply.Info {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var parentTags: JSON?
        public var targetingTagList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(parentTags: JSON? = nil, targetingTagList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.parentTags = parentTags
            self.targetingTagList = targetingTagList
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.ListQuery.Scene {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.ListQuery {
    public enum Scene: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case isp = "ISP"
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var parentTags: JSON?
        public var targetingTagList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(parentTags: JSON? = nil, targetingTagList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.parentTags = parentTags
            self.targetingTagList = targetingTagList
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search.BrandSafetyPartner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IAS": .ias
            case "OPEN_SLATE": .openSlate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ias: "IAS"
        case .openSlate: "OPEN_SLATE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search.BrandSafetyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPANDED_INVENTORY": .expandedInventory
            case "LIMITED_INVENTORY": .limitedInventory
            case "NO_BRAND_SAFETY": .noBrandSafety
            case "STANDARD_INVENTORY": .standardInventory
            case "THIRD_PARTY": .thirdParty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expandedInventory: "EXPANDED_INVENTORY"
        case .limitedInventory: "LIMITED_INVENTORY"
        case .noBrandSafety: "NO_BRAND_SAFETY"
        case .standardInventory: "STANDARD_INVENTORY"
        case .thirdParty: "THIRD_PARTY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search.GeoTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CITY": .city
            case "COUNTRY": .country
            case "DISTRICT": .district
            case "DMA": .dma
            case "POST_TOWN": .postTown
            case "PROVINCE": .province
            case "TOWN": .town
            case "ZIP_CODE": .zipCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .city: "CITY"
        case .country: "COUNTRY"
        case .district: "DISTRICT"
        case .dma: "DMA"
        case .postTown: "POST_TOWN"
        case .province: "PROVINCE"
        case .town: "TOWN"
        case .zipCode: "ZIP_CODE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search.ObjectiveType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_INSTALL": .appInstall
            case "APP_PROMOTION": .appPromotion
            case "CATALOG_SALES": .catalogSales
            case "CONVERSIONS": .conversions
            case "ENGAGEMENT": .engagement
            case "EST_AD": .estAd
            case "LEAD_GENERATION": .leadGeneration
            case "NONE_TYPE": .noneType
            case "PRODUCT_SALES": .productSales
            case "REACH": .reach
            case "RF_APP_INSTALL": .rfAppInstall
            case "RF_ENGAGEMENT": .rfEngagement
            case "RF_REACH": .rfReach
            case "RF_TRAFFIC": .rfTraffic
            case "RF_VIDEO_VIEW": .rfVideoView
            case "SS_HTC_AD": .ssHtcAd
            case "TOPVIEW_REACH": .topviewReach
            case "TRAFFIC": .traffic
            case "VIDEO_VIEWS": .videoViews
            case "WEB_CONVERSIONS": .webConversions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appInstall: "APP_INSTALL"
        case .appPromotion: "APP_PROMOTION"
        case .catalogSales: "CATALOG_SALES"
        case .conversions: "CONVERSIONS"
        case .engagement: "ENGAGEMENT"
        case .estAd: "EST_AD"
        case .leadGeneration: "LEAD_GENERATION"
        case .noneType: "NONE_TYPE"
        case .productSales: "PRODUCT_SALES"
        case .reach: "REACH"
        case .rfAppInstall: "RF_APP_INSTALL"
        case .rfEngagement: "RF_ENGAGEMENT"
        case .rfReach: "RF_REACH"
        case .rfTraffic: "RF_TRAFFIC"
        case .rfVideoView: "RF_VIDEO_VIEW"
        case .ssHtcAd: "SS_HTC_AD"
        case .topviewReach: "TOPVIEW_REACH"
        case .traffic: "TRAFFIC"
        case .videoViews: "VIDEO_VIEWS"
        case .webConversions: "WEB_CONVERSIONS"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search.OperatingSystem {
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

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search.Placements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLACEMENT_VIGO": .placementVigo
            case "PLACEMENT_TIKTOK": .placementTiktok
            case "PLACEMENT_HELO": .placementHelo
            case "PLACEMENT_PANGLE": .placementPangle
            case "PLACEMENT_GLOBAL_APP_BUNDLE": .placementGlobalAppBundle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .placementVigo: "PLACEMENT_VIGO"
        case .placementTiktok: "PLACEMENT_TIKTOK"
        case .placementHelo: "PLACEMENT_HELO"
        case .placementPangle: "PLACEMENT_PANGLE"
        case .placementGlobalAppBundle: "PLACEMENT_GLOBAL_APP_BUNDLE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search.PromotionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_ANDROID": .appAndroid
            case "APP_IOS": .appIos
            case "GAME": .game
            case "LEAD_GENERATION": .leadGeneration
            case "LEAD_GEN_CLICK_TO_CALL": .leadGenClickToCall
            case "LEAD_GEN_CLICK_TO_SOCIAL_MEDIA_APP_MESSAGE": .leadGenClickToSocialMediaAppMessage
            case "LEAD_GEN_CLICK_TO_TT_DIRECT_MESSAGE": .leadGenClickToTtDirectMessage
            case "LIVE_SHOPPING": .liveShopping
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
        case .appAndroid: "APP_ANDROID"
        case .appIos: "APP_IOS"
        case .game: "GAME"
        case .leadGeneration: "LEAD_GENERATION"
        case .leadGenClickToCall: "LEAD_GEN_CLICK_TO_CALL"
        case .leadGenClickToSocialMediaAppMessage: "LEAD_GEN_CLICK_TO_SOCIAL_MEDIA_APP_MESSAGE"
        case .leadGenClickToTtDirectMessage: "LEAD_GEN_CLICK_TO_TT_DIRECT_MESSAGE"
        case .liveShopping: "LIVE_SHOPPING"
        case .productShopping: "PRODUCT_SHOPPING"
        case .tiktokShop: "TIKTOK_SHOP"
        case .videoShopping: "VIDEO_SHOPPING"
        case .website: "WEBSITE"
        case .websiteOrDisplay: "WEBSITE_OR_DISPLAY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search.SearchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BATCH_REGION_SEARCH": .batchRegionSearch
            case "BATCH_ZIPCODE_SEARCH": .batchZipcodeSearch
            case "FUZZY_SEARCH": .fuzzySearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .batchRegionSearch: "BATCH_REGION_SEARCH"
        case .batchZipcodeSearch: "BATCH_ZIPCODE_SEARCH"
        case .fuzzySearch: "FUZZY_SEARCH"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search {
    public enum BrandSafetyPartner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ias
        case openSlate
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search {
    public enum BrandSafetyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expandedInventory
        case limitedInventory
        case noBrandSafety
        case standardInventory
        case thirdParty
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search {
    public enum GeoTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case city
        case country
        case district
        case dma
        case postTown
        case province
        case town
        case zipCode
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search {
    public enum ObjectiveType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appInstall
        case appPromotion
        case catalogSales
        case conversions
        case engagement
        case estAd
        case leadGeneration
        case noneType
        case productSales
        case reach
        case rfAppInstall
        case rfEngagement
        case rfReach
        case rfTraffic
        case rfVideoView
        case ssHtcAd
        case topviewReach
        case traffic
        case videoViews
        case webConversions
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search {
    public enum Placements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case placementVigo
        case placementTiktok
        case placementHelo
        case placementPangle
        case placementGlobalAppBundle
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search {
    public enum PromotionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appAndroid
        case appIos
        case game
        case leadGeneration
        case leadGenClickToCall
        case leadGenClickToSocialMediaAppMessage
        case leadGenClickToTtDirectMessage
        case liveShopping
        case productShopping
        case tiktokShop
        case videoShopping
        case website
        case websiteOrDisplay
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Request.Search {
    public enum SearchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case batchRegionSearch
        case batchZipcodeSearch
        case fuzzySearch
        case other(String)
    }
}

extension TikTokBusinessContracts1.Tool.Targeting.Reply.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var parentTags: JSON?
        public var targetingTagList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(parentTags: JSON? = nil, targetingTagList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.parentTags = parentTags
            self.targetingTagList = targetingTagList
            self.additional = additional
        }
    }
}
