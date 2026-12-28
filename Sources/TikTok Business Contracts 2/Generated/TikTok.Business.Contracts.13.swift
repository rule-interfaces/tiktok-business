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

extension TikTokBusinessContracts2.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductValue: ProductValue.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: TikTokBusinessContracts2.Catalog.ProductValue.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.ProductValue.Reply.Delete
            func file(_ request: TikTokBusinessContracts2.Catalog.ProductValue.Request.File) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.ProductValue.Reply.File
            func log(_ query: TikTokBusinessContracts2.Catalog.ProductValue.Request.LogQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.ProductValue.Reply.Log
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue: HTTP.Interface {}

extension TikTokBusinessContracts2.Catalog.ProductValue.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/product/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.ProductValue.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.ProductValue.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.ProductValue.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.File: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/product/file"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.ProductValue.Request.File.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.ProductValue.Reply.File.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.ProductValue.Reply.File.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Log: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/catalog/product/log"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Catalog.ProductValue.Request.LogQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.ProductValue.Reply.Log.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.ProductValue.Reply.Log.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue {
    public enum Request {}
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String
        public var destinationIds: [String]?
        public var feedId: String?
        public var flightIds: [String]?
        public var hotelIds: [String]?
        public var mediaTitleIds: [String]?
        public var skuIds: [String]?
        public var vehicleIds: [String]?

        public init(
            bcId: String,
            catalogId: String,
            destinationIds: [String]? = nil,
            feedId: String? = nil,
            flightIds: [String]? = nil,
            hotelIds: [String]? = nil,
            mediaTitleIds: [String]? = nil,
            skuIds: [String]? = nil,
            vehicleIds: [String]? = nil
        ) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.destinationIds = destinationIds
            self.feedId = feedId
            self.flightIds = flightIds
            self.hotelIds = hotelIds
            self.mediaTitleIds = mediaTitleIds
            self.skuIds = skuIds
            self.vehicleIds = vehicleIds
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String
        public var fileUrl: String
        public var feedId: Int64?
        public var updateMode: TikTokBusinessContracts2.Catalog.ProductValue.Request.File.UpdateMode?

        public init(bcId: String, catalogId: String, fileUrl: String, feedId: Int64? = nil, updateMode: TikTokBusinessContracts2.Catalog.ProductValue.Request.File.UpdateMode? = nil) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.fileUrl = fileUrl
            self.feedId = feedId
            self.updateMode = updateMode
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct LogQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var catalogId: String
        public var feedLogId: String
        public var advertiserId: String?
        public var language: String?
        public var contextInfo: JSON.Text<TikTokBusinessContracts2.Catalog.ProductValue.Request.LogQuery.ContextInfo>?

        public init(
            bcId: String,
            catalogId: String,
            feedLogId: String,
            advertiserId: String? = nil,
            language: String? = nil,
            contextInfo: JSON.Text<TikTokBusinessContracts2.Catalog.ProductValue.Request.LogQuery.ContextInfo>? = nil
        ) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.feedLogId = feedLogId
            self.advertiserId = advertiserId
            self.language = language
            self.contextInfo = contextInfo
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.ProductValue.Reply.Delete.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.ProductValue.Reply.Delete.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.ProductValue.Reply.File.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.ProductValue.Reply.File.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.ProductValue.Reply.Log.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.ProductValue.Reply.Log.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var feedLogId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(feedLogId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.feedLogId = feedLogId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Request.File.UpdateMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCREMENTAL": .incremental
            case "OVERWRITE": .overwrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incremental: "INCREMENTAL"
        case .overwrite: "OVERWRITE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Request.File {
    public enum UpdateMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incremental
        case overwrite
        case other(String)
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Reply.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var feedLogId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(feedLogId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.feedLogId = feedLogId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Request.LogQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextInfo: Hashable, Sendable, JSON.Coded {
        public var appId: String?
        public var coreUserId: String?
        public var developerId: String?
        public var xForwardedFor: String?
        public var xRealIp: String?

        public init(appId: String? = nil, coreUserId: String? = nil, developerId: String? = nil, xForwardedFor: String? = nil, xRealIp: String? = nil) {
            self.appId = appId
            self.coreUserId = coreUserId
            self.developerId = developerId
            self.xForwardedFor = xForwardedFor
            self.xRealIp = xRealIp
        }
    }
}

extension TikTokBusinessContracts2.Catalog.ProductValue.Reply.Log {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var productFeedLog: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(productFeedLog: JSON? = nil, additional: [String: JSON] = [:]) {
            self.productFeedLog = productFeedLog
            self.additional = additional
        }
    }
}
