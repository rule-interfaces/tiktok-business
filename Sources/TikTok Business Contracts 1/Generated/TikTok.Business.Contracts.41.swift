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

extension TikTokBusinessContracts1.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Advertiser: Advertiser.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts1.Oauth2.Advertiser.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Oauth2.Advertiser.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Oauth2.Advertiser: HTTP.Interface {}

extension TikTokBusinessContracts1.Oauth2.Advertiser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/oauth2/advertiser/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Oauth2.Advertiser.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Oauth2.Advertiser.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Oauth2.Advertiser.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Oauth2.Advertiser {
    public enum Request {}
}

extension TikTokBusinessContracts1.Oauth2.Advertiser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var appId: String
        public var secret: String

        public init(appId: String, secret: String) {
            self.appId = appId
            self.secret = secret
        }
    }
}

extension TikTokBusinessContracts1.Oauth2.Advertiser {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Oauth2.Advertiser.Reply {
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

extension TikTokBusinessContracts1.Oauth2.Advertiser.Request.GetQuery: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "appId": appId as Any,
                "secret": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
