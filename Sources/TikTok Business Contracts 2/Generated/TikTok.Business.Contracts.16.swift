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
    public struct Video: Video.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: TikTokBusinessContracts2.Catalog.Video.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Video.Reply.Delete
            func file(_ request: TikTokBusinessContracts2.Catalog.Video.Request.File) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Video.Reply.File
            func get(_ query: TikTokBusinessContracts2.Catalog.Video.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Video.Reply.Get
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Video: HTTP.Interface {}

extension TikTokBusinessContracts2.Catalog.Video.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/video/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Video.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Video.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Video.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Video.File: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/video/file"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Video.Request.File.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Video.Reply.File.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Video.Reply.File.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Video.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/catalog/video/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Catalog.Video.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Video.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Video.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Video {
    public enum Request {}
}

extension TikTokBusinessContracts2.Catalog.Video.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String
        public var catalogVideoIds: [String]

        public init(bcId: String, catalogId: String, catalogVideoIds: [String]) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.catalogVideoIds = catalogVideoIds
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Video.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String
        public var fileUrl: String
        public var advertiserIds: [String]?

        public init(bcId: String, catalogId: String, fileUrl: String, advertiserIds: [String]? = nil) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.fileUrl = fileUrl
            self.advertiserIds = advertiserIds
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Video.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var catalogId: String
        public var catalogVideoIds: JSON.Text<[String]>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(bcId: String, catalogId: String, catalogVideoIds: JSON.Text<[String]>? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.catalogVideoIds = catalogVideoIds
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Video {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Catalog.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts2.Catalog.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Video.Reply.File.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Video.Reply.File.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Video.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Video.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Video.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Video.Reply.File {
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

extension TikTokBusinessContracts2.Catalog.Video.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var pageInfo: JSON?
        public var videos: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(pageInfo: JSON? = nil, videos: JSON? = nil, additional: [String: JSON] = [:]) {
            self.pageInfo = pageInfo
            self.videos = videos
            self.additional = additional
        }
    }
}
