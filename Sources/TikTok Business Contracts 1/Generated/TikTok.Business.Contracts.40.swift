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

extension TikTokBusinessContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identity: Identity.Interface, Sendable {
        public protocol Interface {
            var video: TikTokBusinessContracts1.Identity.Video { get }
            func create(_ request: TikTokBusinessContracts1.Identity.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Identity.Reply.Create
            func get(_ query: TikTokBusinessContracts1.Identity.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Identity.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Identity: HTTP.Interface {}

extension TikTokBusinessContracts1.Identity.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/identity/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Identity.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Identity.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Identity.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Identity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/identity/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Identity.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Identity.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Identity.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Identity {
    public enum Request {}
}

extension TikTokBusinessContracts1.Identity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var displayName: String
        public var imageUri: String

        public init(advertiserId: String, displayName: String, imageUri: String) {
            self.advertiserId = advertiserId
            self.displayName = displayName
            self.imageUri = imageUri
        }
    }
}

extension TikTokBusinessContracts1.Identity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var identityType: TikTokBusinessContracts1.Identity.Request.GetQuery.IdentityType?
        public var identityAuthorizedBcId: String?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            advertiserId: String,
            identityType: TikTokBusinessContracts1.Identity.Request.GetQuery.IdentityType? = nil,
            identityAuthorizedBcId: String? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.advertiserId = advertiserId
            self.identityType = identityType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Identity {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Identity.Reply {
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

extension TikTokBusinessContracts1.Identity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Identity.Request.GetQuery.IdentityType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Identity.Request.GetQuery {
    public enum IdentityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customizedUser = "CUSTOMIZED_USER"
        case authCode = "AUTH_CODE"
        case ttUser = "TT_USER"
        case bcAuthTt = "BC_AUTH_TT"
    }
}
