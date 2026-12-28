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
    public struct Eventsource: Eventsource.Interface, Sendable {
        public protocol Interface {
            func bind(_ request: TikTokBusinessContracts2.Catalog.Eventsource.Request.Bind) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Eventsource.Reply.Bind
            func unbind(_ request: TikTokBusinessContracts2.Catalog.Eventsource.Request.Unbind) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Eventsource.Reply.Unbind
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Eventsource: HTTP.Interface {}

extension TikTokBusinessContracts2.Catalog.Eventsource.Bind: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/eventsource/bind"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Eventsource.Request.Bind.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Eventsource.Reply.Bind.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Eventsource.Reply.Bind.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Eventsource.Unbind: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/eventsource/unbind"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Eventsource.Request.Unbind.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Eventsource.Reply.Unbind.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Eventsource.Reply.Unbind.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Eventsource {
    public enum Request {}
}

extension TikTokBusinessContracts2.Catalog.Eventsource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bind: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var bcId: String
        public var catalogId: String
        public var appId: String?
        public var pixelCode: String?

        public init(advertiserId: String, bcId: String, catalogId: String, appId: String? = nil, pixelCode: String? = nil) {
            self.advertiserId = advertiserId
            self.bcId = bcId
            self.catalogId = catalogId
            self.appId = appId
            self.pixelCode = pixelCode
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Eventsource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unbind: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var bcId: String
        public var catalogId: String
        public var appId: String?
        public var pixelCode: String?

        public init(advertiserId: String, bcId: String, catalogId: String, appId: String? = nil, pixelCode: String? = nil) {
            self.advertiserId = advertiserId
            self.bcId = bcId
            self.catalogId = catalogId
            self.appId = appId
            self.pixelCode = pixelCode
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Eventsource {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Catalog.Eventsource.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bind: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts2.Catalog.Eventsource.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unbind: Hashable, Sendable, JSON.Coded {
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
