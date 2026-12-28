public import Form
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
    public struct Store: Store.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TikTokBusinessContracts2.GmvMax.Store.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Store.Reply.List
            func shopAdUsageCheck(
                _ query: TikTokBusinessContracts2.GmvMax.Store.Request.ShopAdUsageCheckQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Store.Reply.ShopAdUsageCheck
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Store: HTTP.Interface {}

extension TikTokBusinessContracts2.GmvMax.Store.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/gmv_max/store/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.GmvMax.Store.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.GmvMax.Store.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.GmvMax.Store.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.GmvMax.Store.ShopAdUsageCheck: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/gmv_max/store/shop_ad_usage_check"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.GmvMax.Store.Request.ShopAdUsageCheckQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.GmvMax.Store.Reply.ShopAdUsageCheck.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.GmvMax.Store.Reply.ShopAdUsageCheck.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.GmvMax.Store {
    public enum Request {}
}

extension TikTokBusinessContracts2.GmvMax.Store.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String

        public init(advertiserId: String) {
            self.advertiserId = advertiserId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Store.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ShopAdUsageCheckQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var storeId: String

        public init(advertiserId: String, storeId: String) {
            self.advertiserId = advertiserId
            self.storeId = storeId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Store {
    public enum Reply {}
}

extension TikTokBusinessContracts2.GmvMax.Store.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.GmvMax.Store.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.GmvMax.Store.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Store.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShopAdUsageCheck: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.GmvMax.Store.Reply.ShopAdUsageCheck.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.GmvMax.Store.Reply.ShopAdUsageCheck.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Store.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var storeList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(storeList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.storeList = storeList
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Store.Reply.ShopAdUsageCheck {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var isRunningCustomShopAds: JSON?
        public var promoteAllProductsAllowed: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(isRunningCustomShopAds: JSON? = nil, promoteAllProductsAllowed: JSON? = nil, additional: [String: JSON] = [:]) {
            self.isRunningCustomShopAds = isRunningCustomShopAds
            self.promoteAllProductsAllowed = promoteAllProductsAllowed
            self.additional = additional
        }
    }
}
