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

extension TikTokBusinessContracts1.Identity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Video: Video.Interface, Sendable {
        public protocol Interface {
            func info(_ query: TikTokBusinessContracts1.Identity.Video.Request.InfoQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Identity.Video.Reply.Info
        }
    }
}

extension TikTokBusinessContracts1.Identity.Video: HTTP.Interface {}

extension TikTokBusinessContracts1.Identity.Video.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/identity/video/info"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Identity.Video.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Identity.Video.Reply.Info.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Identity.Video.Reply.Info.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Identity.Video {
    public enum Request {}
}

extension TikTokBusinessContracts1.Identity.Video.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var identityType: TikTokBusinessContracts1.Identity.Video.Request.InfoQuery.IdentityType
        public var identityId: String
        public var itemId: String
        public var identityAuthorizedBcId: String?

        public init(
            advertiserId: String,
            identityType: TikTokBusinessContracts1.Identity.Video.Request.InfoQuery.IdentityType,
            identityId: String,
            itemId: String,
            identityAuthorizedBcId: String? = nil
        ) {
            self.advertiserId = advertiserId
            self.identityType = identityType
            self.identityId = identityId
            self.itemId = itemId
            self.identityAuthorizedBcId = identityAuthorizedBcId
        }
    }
}

extension TikTokBusinessContracts1.Identity.Video {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Identity.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Identity.Video.Request.InfoQuery.IdentityType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Identity.Video.Request.InfoQuery {
    public enum IdentityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authCode = "AUTH_CODE"
        case ttUser = "TT_USER"
        case bcAuthTt = "BC_AUTH_TT"
    }
}
