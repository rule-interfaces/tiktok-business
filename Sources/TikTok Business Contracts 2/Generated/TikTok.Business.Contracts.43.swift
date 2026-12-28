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
    public struct Video: Video.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Video.Reply.Get
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Video: HTTP.Interface {}

extension TikTokBusinessContracts2.GmvMax.Video.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/gmv_max/video/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.self).minimum(1, "identity_list") { $0.identityList?.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.GmvMax.Video.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.GmvMax.Video.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.GmvMax.Video {
    public enum Request {}
}

extension TikTokBusinessContracts2.GmvMax.Video.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var storeId: String
        public var storeAuthorizedBcId: String
        public var spuIdList: JSON.Text<[String]>?
        public var identityList: JSON.Text<[TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.IdentityList]>?
        public var needAuthCodeVideo: Bool?
        public var page: Int64?
        public var pageSize: Int64?
        public var customPostsEligible: Bool?
        public var sortField: TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.SortField?
        public var sortType: TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.SortType?
        public var keyword: String?

        public init(
            advertiserId: String,
            storeId: String,
            storeAuthorizedBcId: String,
            spuIdList: JSON.Text<[String]>? = nil,
            identityList: JSON.Text<[TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.IdentityList]>? = nil,
            needAuthCodeVideo: Bool? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            customPostsEligible: Bool? = nil,
            sortField: TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.SortField? = nil,
            sortType: TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.SortType? = nil,
            keyword: String? = nil
        ) {
            self.advertiserId = advertiserId
            self.storeId = storeId
            self.storeAuthorizedBcId = storeAuthorizedBcId
            self.spuIdList = spuIdList
            self.identityList = identityList
            self.needAuthCodeVideo = needAuthCodeVideo
            self.page = page
            self.pageSize = pageSize
            self.customPostsEligible = customPostsEligible
            self.sortField = sortField
            self.sortType = sortType
            self.keyword = keyword
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Video {
    public enum Reply {}
}

extension TikTokBusinessContracts2.GmvMax.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.GmvMax.Video.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.GmvMax.Video.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.IdentityList.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BC_AUTH_TT": .bcAuthTt
            case "TTS_TT": .ttsTt
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bcAuthTt: "BC_AUTH_TT"
        case .ttsTt: "TTS_TT"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.IdentityList {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bcAuthTt
        case ttsTt
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.SortField {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.SortType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityList: Hashable, Sendable, JSON.Coded {
        public var identityId: String
        public var identityType: TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.IdentityList.IdentityType
        public var identityAuthorizedBcId: String?
        public var identityAuthorizedShopId: String?
        public var storeId: String?

        public init(
            identityId: String,
            identityType: TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.IdentityList.IdentityType,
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

extension TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case gmv = "GMV"
        case videoViews = "VIDEO_VIEWS"
        case videoLikes = "VIDEO_LIKES"
        case clickThroughRate = "CLICK_THROUGH_RATE"
        case orderRate = "ORDER_RATE"
        case postTime = "POST_TIME"
        case productClicks = "PRODUCT_CLICKS"
    }
}

extension TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery {
    public enum SortType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TikTokBusinessContracts2.GmvMax.Video.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var itemList: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(itemList: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.itemList = itemList
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}
