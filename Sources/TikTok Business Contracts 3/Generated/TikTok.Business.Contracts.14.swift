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
    public struct Material: Material.Interface, Sendable {
        public protocol Interface {
            func reviewInfo(
                _ query: TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Material.Reply.ReviewInfo
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Material: HTTP.Interface {}

extension TikTokBusinessContracts3.SmartPlus.Material.ReviewInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/smart_plus/material/review_info"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery.self).minimum(1, "ad_material_ids") { $0.adMaterialIds.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Material.Reply.ReviewInfo.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Material.Reply.ReviewInfo.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Material {
    public enum Request {}
}

extension TikTokBusinessContracts3.SmartPlus.Material.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReviewInfoQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var adMaterialIds: JSON.Text<[String]>
        public var extraInfoSetting: JSON.Text<TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery.ExtraInfoSetting>?
        public var lang: String?
        public var contextInfo: JSON.Text<TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery.ContextInfo>?

        public init(
            advertiserId: String,
            adMaterialIds: JSON.Text<[String]>,
            extraInfoSetting: JSON.Text<TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery.ExtraInfoSetting>? = nil,
            lang: String? = nil,
            contextInfo: JSON.Text<TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery.ContextInfo>? = nil
        ) {
            self.advertiserId = advertiserId
            self.adMaterialIds = adMaterialIds
            self.extraInfoSetting = extraInfoSetting
            self.lang = lang
            self.contextInfo = contextInfo
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Material {
    public enum Reply {}
}

extension TikTokBusinessContracts3.SmartPlus.Material.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewInfo: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Material.Reply.ReviewInfo.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Material.Reply.ReviewInfo.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery {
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

extension TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery {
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

extension TikTokBusinessContracts3.SmartPlus.Material.Reply.ReviewInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var materialReviewInfos: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(materialReviewInfos: JSON? = nil, additional: [String: JSON] = [:]) {
            self.materialReviewInfos = materialReviewInfos
            self.additional = additional
        }
    }
}
