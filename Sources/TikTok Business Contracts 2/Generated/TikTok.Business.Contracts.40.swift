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
    public struct OccupiedCustomShopAds: OccupiedCustomShopAds.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Reply.List
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds: HTTP.Interface {}

extension TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/gmv_max/occupied_custom_shop_ads/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds {
    public enum Request {}
}

extension TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var storeId: String
        public var assetIds: JSON.Text<[String]>
        public var occupiedAssetType: TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery.OccupiedAssetType

        public init(
            advertiserId: String,
            storeId: String,
            assetIds: JSON.Text<[String]>,
            occupiedAssetType: TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery.OccupiedAssetType
        ) {
            self.advertiserId = advertiserId
            self.storeId = storeId
            self.assetIds = assetIds
            self.occupiedAssetType = occupiedAssetType
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds {
    public enum Reply {}
}

extension TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery.OccupiedAssetType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery {
    public enum OccupiedAssetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case identityBcAuthTt = "IDENTITY_BC_AUTH_TT"
        case identityTtsTt = "IDENTITY_TTS_TT"
        case identityTtUser = "IDENTITY_TT_USER"
        case shop = "SHOP"
        case spu = "SPU"
    }
}

extension TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var occupiedCustomShopAds: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(occupiedCustomShopAds: JSON? = nil, additional: [String: JSON] = [:]) {
            self.occupiedCustomShopAds = occupiedCustomShopAds
            self.additional = additional
        }
    }
}
