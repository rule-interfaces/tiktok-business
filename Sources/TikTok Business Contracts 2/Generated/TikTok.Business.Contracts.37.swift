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

extension TikTokBusinessContracts2.GmvMax {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomAnchorVideoList: CustomAnchorVideoList.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Reply.Get
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList: HTTP.Interface {}

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/gmv_max/custom_anchor_video_list/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList {
    public enum Request {}
}

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: Int64
        public var campaignCustomAnchorVideoId: Int64
        public var customAnchorVideoList: JSON.Text<[TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList]>

        public init(
            advertiserId: Int64,
            campaignCustomAnchorVideoId: Int64,
            customAnchorVideoList: JSON.Text<[TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList]>
        ) {
            self.advertiserId = advertiserId
            self.campaignCustomAnchorVideoId = campaignCustomAnchorVideoId
            self.customAnchorVideoList = customAnchorVideoList
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList {
    public enum Reply {}
}

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList.IdentityInfo.IdentityType {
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

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList.IdentityInfo {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case bcAuthTt
        case ttsTt
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityInfo: Hashable, Sendable, JSON.Coded {
        public var identityId: String
        public var identityType: TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList.IdentityInfo.IdentityType
        public var identityAuthorizedBcId: String?
        public var identityAuthorizedShopId: String?
        public var storeId: String?

        public init(
            identityId: String,
            identityType: TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList.IdentityInfo.IdentityType,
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

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAnchorVideoList: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var identityInfo: TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList.IdentityInfo?
        public var spuIdList: [String]?

        public init(itemId: String, identityInfo: TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList.IdentityInfo? = nil, spuIdList: [String]? = nil) {
            self.itemId = itemId
            self.identityInfo = identityInfo
            self.spuIdList = spuIdList
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var customAnchorVideoList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(customAnchorVideoList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.customAnchorVideoList = customAnchorVideoList
            self.additional = additional
        }
    }
}
