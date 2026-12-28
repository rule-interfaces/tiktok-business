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

extension TikTokBusinessContracts1.Bc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pixel: Pixel.Interface, Sendable {
        public protocol Interface {
            var link: TikTokBusinessContracts1.Bc.Pixel.Link { get }
            func transfer(_ request: TikTokBusinessContracts1.Bc.Pixel.Request.Transfer) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Pixel.Reply.Transfer
        }
    }
}

extension TikTokBusinessContracts1.Bc.Pixel: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Pixel.Transfer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/pixel/transfer"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Pixel.Request.Transfer.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Pixel.Reply.Transfer.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Pixel.Reply.Transfer.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Pixel {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Pixel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var pixelCode: String

        public init(bcId: String, pixelCode: String) {
            self.bcId = bcId
            self.pixelCode = pixelCode
        }
    }
}

extension TikTokBusinessContracts1.Bc.Pixel {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Pixel.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Pixel.Reply.Transfer.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Pixel.Reply.Transfer.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Pixel.Reply.Transfer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var assetId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(assetId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.assetId = assetId
            self.additional = additional
        }
    }
}
