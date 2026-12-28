public import Form
public import Form_JSON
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

extension TikTokBusinessContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offline: Offline.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TikTokBusinessContracts2.Offline.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Offline.Reply.Create
            func delete(_ request: TikTokBusinessContracts2.Offline.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Offline.Reply.Delete
            func get(_ query: TikTokBusinessContracts2.Offline.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Offline.Reply.Get
            func update(_ request: TikTokBusinessContracts2.Offline.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Offline.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.Offline: HTTP.Interface {}

extension TikTokBusinessContracts2.Offline.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/offline/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Offline.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Offline.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Offline.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Offline.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/offline/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Offline.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Offline.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Offline.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Offline.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/offline/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Offline.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Offline.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Offline.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Offline.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/offline/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Offline.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Offline.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Offline.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Offline {
    public enum Request {}
}

extension TikTokBusinessContracts2.Offline.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var description: String
        public var name: String
        public var autoTracking: Bool?

        public init(advertiserId: String, description: String, name: String, autoTracking: Bool? = nil) {
            self.advertiserId = advertiserId
            self.description = description
            self.name = name
            self.autoTracking = autoTracking
        }
    }
}

extension TikTokBusinessContracts2.Offline.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var eventSetId: String

        public init(advertiserId: String, eventSetId: String) {
            self.advertiserId = advertiserId
            self.eventSetId = eventSetId
        }
    }
}

extension TikTokBusinessContracts2.Offline.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String?
        public var eventSetIds: JSON.Text<[String]>?
        public var name: String?

        public init(advertiserId: String? = nil, eventSetIds: JSON.Text<[String]>? = nil, name: String? = nil) {
            self.advertiserId = advertiserId
            self.eventSetIds = eventSetIds
            self.name = name
        }
    }
}

extension TikTokBusinessContracts2.Offline.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var eventSetId: String
        public var autoTracking: Bool?
        public var name: String?

        public init(advertiserId: String, eventSetId: String, autoTracking: Bool? = nil, name: String? = nil) {
            self.advertiserId = advertiserId
            self.eventSetId = eventSetId
            self.autoTracking = autoTracking
            self.name = name
        }
    }
}

extension TikTokBusinessContracts2.Offline {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Offline.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Offline.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Offline.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Offline.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Offline.Reply.Delete.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Offline.Reply.Delete.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Offline.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Offline.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Offline.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Offline.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Offline.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Offline.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Offline.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var eventSetId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(eventSetId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.eventSetId = eventSetId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Offline.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var test: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(test: JSON? = nil, additional: [String: JSON] = [:]) {
            self.test = test
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Offline.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var eventSetList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(eventSetList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.eventSetList = eventSetList
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Offline.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advertiserId: JSON?
        public var autoTracking: JSON?
        public var createTime: JSON?
        public var description: JSON?
        public var eventSetId: JSON?
        public var name: JSON?
        public var updateTime: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            advertiserId: JSON? = nil,
            autoTracking: JSON? = nil,
            createTime: JSON? = nil,
            description: JSON? = nil,
            eventSetId: JSON? = nil,
            name: JSON? = nil,
            updateTime: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.advertiserId = advertiserId
            self.autoTracking = autoTracking
            self.createTime = createTime
            self.description = description
            self.eventSetId = eventSetId
            self.name = name
            self.updateTime = updateTime
            self.additional = additional
        }
    }
}
