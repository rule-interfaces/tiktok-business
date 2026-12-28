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

extension TikTokBusinessContracts1.Bc.Pixel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Link: Link.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts1.Bc.Pixel.Link.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Get
            func update(_ request: TikTokBusinessContracts1.Bc.Pixel.Link.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Bc.Pixel.Link: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Pixel.Link.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/pixel/link/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Pixel.Link.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Pixel.Link.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/pixel/link/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Pixel.Link.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Pixel.Link {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Pixel.Link.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var pixelCode: String
        public var page: Int64?
        public var pageSize: Int64?

        public init(bcId: String, pixelCode: String, page: Int64? = nil, pageSize: Int64? = nil) {
            self.bcId = bcId
            self.pixelCode = pixelCode
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.Pixel.Link.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserIds: [String]
        public var bcId: String
        public var pixelCode: String
        public var relationStatus: TikTokBusinessContracts1.Bc.Pixel.Link.Request.Update.RelationStatus

        public init(advertiserIds: [String], bcId: String, pixelCode: String, relationStatus: TikTokBusinessContracts1.Bc.Pixel.Link.Request.Update.RelationStatus) {
            self.advertiserIds = advertiserIds
            self.bcId = bcId
            self.pixelCode = pixelCode
            self.relationStatus = relationStatus
        }
    }
}

extension TikTokBusinessContracts1.Bc.Pixel.Link {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Pixel.Link.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Pixel.Link.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Bc.Pixel.Link.Request.Update.RelationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LINK": .link
            case "UNLINK": .unlink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .link: "LINK"
        case .unlink: "UNLINK"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Pixel.Link.Request.Update {
    public enum RelationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case link
        case unlink
        case other(String)
    }
}
