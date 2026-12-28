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
    public struct Bid: Bid.Interface, Sendable {
        public protocol Interface {
            func recommend(_ query: TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Bid.Reply.Recommend
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Bid: HTTP.Interface {}

extension TikTokBusinessContracts2.GmvMax.Bid.Recommend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/gmv_max/bid/recommend"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery.self).minimum(1, "item_group_ids") { $0.itemGroupIds?.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.GmvMax.Bid.Reply.Recommend.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.GmvMax.Bid.Reply.Recommend.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.GmvMax.Bid {
    public enum Request {}
}

extension TikTokBusinessContracts2.GmvMax.Bid.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RecommendQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var storeId: String
        public var shoppingAdsType: TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery.ShoppingAdsType
        public let optimizationGoal: TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery.OptimizationGoal
        public var itemGroupIds: JSON.Text<[String]>?
        public var identityId: String?

        public init(
            advertiserId: String,
            storeId: String,
            shoppingAdsType: TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery.ShoppingAdsType,
            itemGroupIds: JSON.Text<[String]>? = nil,
            identityId: String? = nil
        ) {
            self.advertiserId = advertiserId
            self.storeId = storeId
            self.shoppingAdsType = shoppingAdsType
            self.itemGroupIds = itemGroupIds
            self.identityId = identityId
            self.optimizationGoal = .value
        }

        private init(
            advertiserId: String,
            storeId: String,
            shoppingAdsType: TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery.ShoppingAdsType,
            optimizationGoal: TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery.OptimizationGoal,
            itemGroupIds: JSON.Text<[String]>?,
            identityId: String?
        ) {
            self.advertiserId = advertiserId
            self.storeId = storeId
            self.shoppingAdsType = shoppingAdsType
            self.optimizationGoal = optimizationGoal
            self.itemGroupIds = itemGroupIds
            self.identityId = identityId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Bid {
    public enum Reply {}
}

extension TikTokBusinessContracts2.GmvMax.Bid.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommend: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.GmvMax.Bid.Reply.Recommend.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.GmvMax.Bid.Reply.Recommend.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery.ShoppingAdsType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery.OptimizationGoal {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery {
    public enum ShoppingAdsType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case live = "LIVE"
        case product = "PRODUCT"
    }
}

extension TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery {
    public enum OptimizationGoal: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case value = "VALUE"
    }
}

extension TikTokBusinessContracts2.GmvMax.Bid.Reply.Recommend {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var budget: JSON?
        public var cpaBid: JSON?
        public var roasBid: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(budget: JSON? = nil, cpaBid: JSON? = nil, roasBid: JSON? = nil, additional: [String: JSON] = [:]) {
            self.budget = budget
            self.cpaBid = cpaBid
            self.roasBid = roasBid
            self.additional = additional
        }
    }
}
