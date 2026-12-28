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
    public struct Set: TikTokBusinessContracts2.Catalog.Set.Interface, Sendable {
        public protocol Interface {
            var productValue: TikTokBusinessContracts2.Catalog.Set.ProductValue { get }
            func delete(_ request: TikTokBusinessContracts2.Catalog.Set.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Set.Reply.Delete
            func get(_ query: TikTokBusinessContracts2.Catalog.Set.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Set.Reply.Get
            func update(_ request: TikTokBusinessContracts2.Catalog.Set.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Set.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set: HTTP.Interface {}

extension TikTokBusinessContracts2.Catalog.Set.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/set/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Set.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Set.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Set.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Set.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/catalog/set/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Catalog.Set.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Set.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Set.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Set.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/set/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Set.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Set.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Set.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Set {
    public enum Request {}
}

extension TikTokBusinessContracts2.Catalog.Set.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String
        public var productSetIds: [String]

        public init(bcId: String, catalogId: String, productSetIds: [String]) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.productSetIds = productSetIds
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var catalogId: String
        public var bcId: String
        public var productSetId: String?
        public var returnProductCount: Bool?

        public init(catalogId: String, bcId: String, productSetId: String? = nil, returnProductCount: Bool? = nil) {
            self.catalogId = catalogId
            self.bcId = bcId
            self.productSetId = productSetId
            self.returnProductCount = returnProductCount
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String
        public var productSetId: String
        public var conditions: TikTokBusinessContracts2.Catalog.Set.Request.Update.Conditions?
        public var productSetName: String?

        public init(bcId: String, catalogId: String, productSetId: String, conditions: TikTokBusinessContracts2.Catalog.Set.Request.Update.Conditions? = nil, productSetName: String? = nil) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.productSetId = productSetId
            self.conditions = conditions
            self.productSetName = productSetName
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Catalog.Set.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Set.Reply.Delete.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Set.Reply.Delete.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Set.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Set.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Set.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Set.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var productSetIds: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(productSetIds: JSON? = nil, additional: [String: JSON] = [:]) {
            self.productSetIds = productSetIds
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set.Reply.Get {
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

extension TikTokBusinessContracts2.Catalog.Set.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var and: [JSON]?
        public var or: [JSON]?

        public init(and: [JSON]? = nil, or: [JSON]? = nil) {
            self.and = and
            self.or = or
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var productCount: JSON?
        public var productSetId: JSON?
        public var productSetName: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(productCount: JSON? = nil, productSetId: JSON? = nil, productSetName: JSON? = nil, additional: [String: JSON] = [:]) {
            self.productCount = productCount
            self.productSetId = productSetId
            self.productSetName = productSetName
            self.additional = additional
        }
    }
}
