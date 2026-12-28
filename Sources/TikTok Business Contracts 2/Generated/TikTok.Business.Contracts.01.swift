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

extension TikTokBusinessContracts2.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OptimizationEvent: OptimizationEvent.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.OptimizationEvent.Reply.CallAsFunction
            func retargeting(
                _ query: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.RetargetingQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.OptimizationEvent.Reply.Retargeting
        }
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent: HTTP.Interface {}

extension TikTokBusinessContracts2.App.OptimizationEvent.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/app/optimization_event"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.self).minimum(1, "placement") { $0.placement?.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.App.OptimizationEvent.Reply.CallAsFunction.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.App.OptimizationEvent.Reply.CallAsFunction.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.Retargeting: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/app/optimization_event/retargeting"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.RetargetingQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.App.OptimizationEvent.Reply.Retargeting.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.App.OptimizationEvent.Reply.Retargeting.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent {
    public enum RequestValues {}
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var appId: String
        public var advertiserId: String
        public var optimizationGoal: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.OptimizationGoal
        public var placement: JSON.Text<[TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.Placement]>?
        public var placementType: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.PlacementType?
        public var objective: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.Objective?
        public var availableOnly: Bool?
        public var isSkan: Bool?
        public var appPromotionType: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.AppPromotionType?

        public init(
            appId: String,
            advertiserId: String,
            optimizationGoal: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.OptimizationGoal,
            placement: JSON.Text<[TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.Placement]>? = nil,
            placementType: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.PlacementType? = nil,
            objective: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.Objective? = nil,
            availableOnly: Bool? = nil,
            isSkan: Bool? = nil,
            appPromotionType: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.AppPromotionType? = nil
        ) {
            self.appId = appId
            self.advertiserId = advertiserId
            self.optimizationGoal = optimizationGoal
            self.placement = placement
            self.placementType = placementType
            self.objective = objective
            self.availableOnly = availableOnly
            self.isSkan = isSkan
            self.appPromotionType = appPromotionType
        }
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct RetargetingQuery: Hashable, Sendable, Form.Coded {
        public var appId: String
        public var advertiserId: String

        public init(appId: String, advertiserId: String) {
            self.appId = appId
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent {
    public enum Reply {}
}

extension TikTokBusinessContracts2.App.OptimizationEvent.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.App.OptimizationEvent.Reply.CallAsFunction.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.App.OptimizationEvent.Reply.CallAsFunction.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retargeting: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.App.OptimizationEvent.Reply.Retargeting.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.App.OptimizationEvent.Reply.Retargeting.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.Placement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLACEMENT_TOPBUZZ": .placementTopbuzz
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
        case .placementTopbuzz: "PLACEMENT_TOPBUZZ"
        case .placementVigo: "PLACEMENT_VIGO"
        case .placementTiktok: "PLACEMENT_TIKTOK"
        case .placementHelo: "PLACEMENT_HELO"
        case .placementPangle: "PLACEMENT_PANGLE"
        case .placementGlobalAppBundle: "PLACEMENT_GLOBAL_APP_BUNDLE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.PlacementType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.OptimizationGoal {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.Objective {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.AppPromotionType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery {
    public enum Placement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case placementTopbuzz
        case placementVigo
        case placementTiktok
        case placementHelo
        case placementPangle
        case placementGlobalAppBundle
        case other(String)
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery {
    public enum PlacementType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case placementTypeNormal = "PLACEMENT_TYPE_NORMAL"
        case placementTypeAutomatic = "PLACEMENT_TYPE_AUTOMATIC"
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery {
    public enum OptimizationGoal: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case anchorClick = "ANCHOR_CLICK"
        case anchorClickPurchase = "ANCHOR_CLICK_PURCHASE"
        case automatedValue = "AUTOMATED_VALUE"
        case click = "CLICK"
        case conversation = "CONVERSATION"
        case conversionLeads = "CONVERSION_LEADS"
        case convert = "CONVERT"
        case destinationVisit = "DESTINATION_VISIT"
        case engagedView = "ENGAGED_VIEW"
        case engagedViewFifteem = "ENGAGED_VIEW_FIFTEEM"
        case followers = "FOLLOWERS"
        case install = "INSTALL"
        case inAppEvent = "IN_APP_EVENT"
        case leadGeneration = "LEAD_GENERATION"
        case message = "MESSAGE"
        case mtLiveFollow = "MT_LIVE_FOLLOW"
        case mtLiveRoom = "MT_LIVE_ROOM"
        case mtLiveShopping = "MT_LIVE_SHOPPING"
        case pageVisit = "PAGE_VISIT"
        case postEngagemnt = "POST_ENGAGEMNT"
        case preferredLead = "PREFERRED_LEAD"
        case productClickInLive = "PRODUCT_CLICK_IN_LIVE"
        case profileViews = "PROFILE_VIEWS"
        case reach = "REACH"
        case show = "SHOW"
        case trafficLandingPageView = "TRAFFIC_LANDING_PAGE_VIEW"
        case value = "VALUE"
        case videoView = "VIDEO_VIEW"
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery {
    public enum Objective: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noneType = "NONE_TYPE"
        case traffic = "TRAFFIC"
        case appInstall = "APP_INSTALL"
        case conversions = "CONVERSIONS"
        case videoView = "VIDEO_VIEW"
        case reach = "REACH"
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

extension TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery {
    public enum AppPromotionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appInstall = "APP_INSTALL"
        case appPreregistration = "APP_PREREGISTRATION"
        case appRetargeting = "APP_RETARGETING"
        case unset = "UNSET"
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var optimizationEvents: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(optimizationEvents: JSON? = nil, additional: [String: JSON] = [:]) {
            self.optimizationEvents = optimizationEvents
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.App.OptimizationEvent.Reply.Retargeting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var optimizationEvents: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(optimizationEvents: JSON? = nil, additional: [String: JSON] = [:]) {
            self.optimizationEvents = optimizationEvents
            self.additional = additional
        }
    }
}
