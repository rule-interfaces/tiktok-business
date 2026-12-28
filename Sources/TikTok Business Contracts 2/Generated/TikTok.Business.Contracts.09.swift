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

extension TikTokBusinessContracts2.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventsourceBind: EventsourceBind.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts2.Catalog.EventsourceBind.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.EventsourceBind.Reply.Get
        }
    }
}

extension TikTokBusinessContracts2.Catalog.EventsourceBind: HTTP.Interface {}

extension TikTokBusinessContracts2.Catalog.EventsourceBind.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/catalog/eventsource_bind/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Catalog.EventsourceBind.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.EventsourceBind.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.EventsourceBind.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.EventsourceBind {
    public enum Request {}
}

extension TikTokBusinessContracts2.Catalog.EventsourceBind.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var catalogId: String
        public var bcId: String

        public init(catalogId: String, bcId: String) {
            self.catalogId = catalogId
            self.bcId = bcId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.EventsourceBind {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Catalog.EventsourceBind.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.EventsourceBind.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.EventsourceBind.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.EventsourceBind.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var catalogId: JSON?
        public var eventSources: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(catalogId: JSON? = nil, eventSources: JSON? = nil, additional: [String: JSON] = [:]) {
            self.catalogId = catalogId
            self.eventSources = eventSources
            self.additional = additional
        }
    }
}
