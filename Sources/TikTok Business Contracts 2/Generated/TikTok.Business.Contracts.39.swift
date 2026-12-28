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
    public struct Identity: Identity.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts2.GmvMax.Identity.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Identity.Reply.Get
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Identity: HTTP.Interface {}

extension TikTokBusinessContracts2.GmvMax.Identity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/gmv_max/identity/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.GmvMax.Identity.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.GmvMax.Identity.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.GmvMax.Identity.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.GmvMax.Identity {
    public enum Request {}
}

extension TikTokBusinessContracts2.GmvMax.Identity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var storeId: String
        public var storeAuthorizedBcId: String

        public init(advertiserId: String, storeId: String, storeAuthorizedBcId: String) {
            self.advertiserId = advertiserId
            self.storeId = storeId
            self.storeAuthorizedBcId = storeAuthorizedBcId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Identity {
    public enum Reply {}
}

extension TikTokBusinessContracts2.GmvMax.Identity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.GmvMax.Identity.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.GmvMax.Identity.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.Identity.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var identityList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(identityList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.identityList = identityList
            self.additional = additional
        }
    }
}
