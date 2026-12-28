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
    public struct ExclusiveAuthorization: ExclusiveAuthorization.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Request.Create
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Create
            func get(
                _ query: TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Request.GetQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Get
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization: HTTP.Interface {}

extension TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/gmv_max/exclusive_authorization/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/gmv_max/exclusive_authorization/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization {
    public enum Request {}
}

extension TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var storeAuthorizedBcId: String
        public var storeId: String

        public init(advertiserId: String, storeAuthorizedBcId: String, storeId: String) {
            self.advertiserId = advertiserId
            self.storeAuthorizedBcId = storeAuthorizedBcId
            self.storeId = storeId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Request {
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

extension TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization {
    public enum Reply {}
}

extension TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: JSON? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advertiserId: JSON?
        public var advertiserName: JSON?
        public var advertiserStatus: JSON?
        public var authorizationStatus: JSON?
        public var identityId: JSON?
        public var storeId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            advertiserId: JSON? = nil,
            advertiserName: JSON? = nil,
            advertiserStatus: JSON? = nil,
            authorizationStatus: JSON? = nil,
            identityId: JSON? = nil,
            storeId: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.advertiserId = advertiserId
            self.advertiserName = advertiserName
            self.advertiserStatus = advertiserStatus
            self.authorizationStatus = authorizationStatus
            self.identityId = identityId
            self.storeId = storeId
            self.additional = additional
        }
    }
}
