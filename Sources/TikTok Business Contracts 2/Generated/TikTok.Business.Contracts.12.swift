public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts2.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LocationCurrency: LocationCurrency.Interface, Sendable {
        public protocol Interface {
            func get() async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.LocationCurrency.Reply.Get
        }
    }
}

extension TikTokBusinessContracts2.Catalog.LocationCurrency: HTTP.Interface {}

extension TikTokBusinessContracts2.Catalog.LocationCurrency.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/catalog/location_currency/get"
        HTTP.Segment("")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.LocationCurrency.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.LocationCurrency.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.LocationCurrency {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Catalog.LocationCurrency.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.LocationCurrency.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.LocationCurrency.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.LocationCurrency.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.additional = additional
        }
    }
}
