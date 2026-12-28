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
    public struct ContextualTag: ContextualTag.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.ContextualTag.Reply.Get
            func info(_ query: TikTokBusinessContracts1.Tool.ContextualTag.Request.InfoQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.ContextualTag.Reply.Info
        }
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag: HTTP.Interface {}

extension TikTokBusinessContracts1.Tool.ContextualTag.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/contextual_tag/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.ContextualTag.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.ContextualTag.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/tool/contextual_tag/info"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Tool.ContextualTag.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Tool.ContextualTag.Reply.Info.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Tool.ContextualTag.Reply.Info.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag {
    public enum Request {}
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var objectiveType: TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.ObjectiveType
        public var regionCodes: JSON.Text<[String]>?
        public var brandSafetyType: TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.BrandSafetyType?
        public var rfCampaignType: TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.RfCampaignType?

        public init(
            advertiserId: String,
            objectiveType: TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.ObjectiveType,
            regionCodes: JSON.Text<[String]>? = nil,
            brandSafetyType: TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.BrandSafetyType? = nil,
            rfCampaignType: TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.RfCampaignType? = nil
        ) {
            self.advertiserId = advertiserId
            self.objectiveType = objectiveType
            self.regionCodes = regionCodes
            self.brandSafetyType = brandSafetyType
            self.rfCampaignType = rfCampaignType
        }
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var contextualTagIds: JSON.Text<[String]>

        public init(advertiserId: String, contextualTagIds: JSON.Text<[String]>) {
            self.advertiserId = advertiserId
            self.contextualTagIds = contextualTagIds
        }
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.ContextualTag.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.ContextualTag.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Tool.ContextualTag.Reply.Info.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Tool.ContextualTag.Reply.Info.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.ObjectiveType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.BrandSafetyType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.RfCampaignType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery {
    public enum ObjectiveType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case reach = "REACH"
        case videoViews = "VIDEO_VIEWS"
        case rfReach = "RF_REACH"
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery {
    public enum BrandSafetyType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case expandedInventory = "EXPANDED_INVENTORY"
        case limitedInventory = "LIMITED_INVENTORY"
        case noBrandSafety = "NO_BRAND_SAFETY"
        case standardInventory = "STANDARD_INVENTORY"
        case thirdParty = "THIRD_PARTY"
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery {
    public enum RfCampaignType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pulse = "PULSE"
        case standard = "STANDARD"
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var contextualTagList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(contextualTagList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.contextualTagList = contextualTagList
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Tool.ContextualTag.Reply.Info {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var contextualTagList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(contextualTagList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.contextualTagList = contextualTagList
            self.additional = additional
        }
    }
}
