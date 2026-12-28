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

extension TikTokBusinessContracts2.Dmp.CustomAudience {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Share: Share.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.CallAsFunction
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.CallAsFunction
            func cancel(
                _ request: TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.Cancel
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Cancel
            func log(
                _ query: TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.LogQuery
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Log
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share: HTTP.Interface {}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/custom_audience/share"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.CallAsFunction.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.CallAsFunction.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/custom_audience/share/cancel"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.Cancel.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Cancel.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Cancel.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.Log: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/dmp/custom_audience/share/log"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.LogQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Log.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Log.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share {
    public enum RequestValues {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var customAudienceIds: [String]
        public var sharedAdvertiserIds: [String]
        public var contextInfo: TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.CallAsFunction.ContextInfo?

        public init(
            advertiserId: String,
            customAudienceIds: [String],
            sharedAdvertiserIds: [String],
            contextInfo: TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.CallAsFunction.ContextInfo? = nil
        ) {
            self.advertiserId = advertiserId
            self.customAudienceIds = customAudienceIds
            self.sharedAdvertiserIds = sharedAdvertiserIds
            self.contextInfo = contextInfo
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var customAudienceId: String
        public var sharedAdvertiserId: String

        public init(advertiserId: String, customAudienceId: String, sharedAdvertiserId: String) {
            self.advertiserId = advertiserId
            self.customAudienceId = customAudienceId
            self.sharedAdvertiserId = sharedAdvertiserId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct LogQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var customAudienceId: String

        public init(advertiserId: String, customAudienceId: String) {
            self.advertiserId = advertiserId
            self.customAudienceId = customAudienceId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Log.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Log.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextInfo: Hashable, Sendable, JSON.Coded {
        public var appId: Int64?
        public var coreUserId: Int64?
        public var developerId: Int64?
        public var xForwardedFor: String?
        public var xRealIp: String?

        public init(appId: Int64? = nil, coreUserId: Int64? = nil, developerId: Int64? = nil, xForwardedFor: String? = nil, xRealIp: String? = nil) {
            self.appId = appId
            self.coreUserId = coreUserId
            self.developerId = developerId
            self.xForwardedFor = xForwardedFor
            self.xRealIp = xRealIp
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Log {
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
