public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts1.Bc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Image: Image.Interface, Sendable {
        public protocol Interface {
            func upload(_ request: TikTokBusinessContracts1.Bc.Image.Request.Upload) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Image.Reply.Upload
        }
    }
}

extension TikTokBusinessContracts1.Bc.Image: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Image.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/image/upload"
        HTTP.Segment("")
        HTTP.Body.multipart(TikTokBusinessContracts1.Bc.Image.Request.Upload.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Image.Reply.Upload.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Image.Reply.Upload.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Image {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Image.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var bcId: String
        public var imageFile: HTTP.Body.Multipart.File?

        public init(bcId: String, imageFile: HTTP.Body.Multipart.File? = nil) {
            self.bcId = bcId
            self.imageFile = imageFile
        }
    }
}

extension TikTokBusinessContracts1.Bc.Image {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Image.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upload: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Image.Reply.Upload.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Image.Reply.Upload.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Image.Request.Upload {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(bcId: values.bcId, imageFile: files["image_file"]?.first)
    }

    public var values: Values { .init(bcId: bcId) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["image_file"] = imageFile.map { [$0] }
        return parts
    }
}

extension TikTokBusinessContracts1.Bc.Image.Request.Upload {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var bcId: String

        public init(bcId: String) {
            self.bcId = bcId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Image.Reply.Upload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var imageId: JSON?
        public var imageUrl: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(imageId: JSON? = nil, imageUrl: JSON? = nil, additional: [String: JSON] = [:]) {
            self.imageId = imageId
            self.imageUrl = imageUrl
            self.additional = additional
        }
    }
}
