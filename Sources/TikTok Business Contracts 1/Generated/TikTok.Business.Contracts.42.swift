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

extension TikTokBusinessContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var advertiser: TikTokBusinessContracts1.Oauth2.Advertiser { get }
            func accessToken(_ request: TikTokBusinessContracts1.Oauth2.Request.AccessToken) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Oauth2.Reply.AccessToken
        }
    }
}

extension TikTokBusinessContracts1.Oauth2: HTTP.Interface {}

extension TikTokBusinessContracts1.Oauth2.AccessToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/oauth2/access_token"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Oauth2.Request.AccessToken.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Oauth2.Reply.AccessToken.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Oauth2.Reply.AccessToken.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Oauth2 {
    public enum Request {}
}

extension TikTokBusinessContracts1.Oauth2.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessToken: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var authCode: String
        public var secret: String

        public init(appId: String, authCode: String, secret: String) {
            self.appId = appId
            self.authCode = authCode
            self.secret = secret
        }
    }
}

extension TikTokBusinessContracts1.Oauth2 {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Oauth2.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessToken: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Oauth2.Reply.AccessToken.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Oauth2.Reply.AccessToken.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Oauth2.Request.AccessToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "appId": appId as Any,
                "authCode": "hidden",
                "secret": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension TikTokBusinessContracts1.Oauth2.Reply.AccessToken.Data: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessToken": accessToken.map { _ in "hidden" } as Any,
                "refreshToken": refreshToken.map { _ in "hidden" } as Any,
                "additional": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension TikTokBusinessContracts1.Oauth2.Reply.AccessToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var refreshToken: String?
        @Rest
        public var additional: [String: JSON]

        public init(accessToken: String? = nil, refreshToken: String? = nil, additional: [String: JSON] = [:]) {
            self.accessToken = accessToken
            self.refreshToken = refreshToken
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Oauth2.Reply.AccessToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "code": code as Any,
                "data": data.map { _ in "hidden" } as Any,
                "message": message as Any,
                "requestId": requestId as Any,
            ],
            displayStyle: .struct
        )
    }
}
