public import Form
public import Form_JSON
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts1.File.Image {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ad: Ad.Interface, Sendable {
        public protocol Interface {
            func info(_ query: TikTokBusinessContracts1.File.Image.Ad.Request.InfoQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.File.Image.Ad.Reply.Info
            func upload(_ request: TikTokBusinessContracts1.File.Image.Ad.Request.Upload) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.File.Image.Ad.Reply.Upload
        }
    }
}

extension TikTokBusinessContracts1.File.Image.Ad: HTTP.Interface {}

extension TikTokBusinessContracts1.File.Image.Ad.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/file/image/ad/info"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.File.Image.Ad.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.File.Image.Ad.Reply.Info.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.File.Image.Ad.Reply.Info.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.File.Image.Ad.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/file/image/ad/upload"
        HTTP.Segment("")
        HTTP.Body.multipart(TikTokBusinessContracts1.File.Image.Ad.Request.Upload.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.File.Image.Ad.Reply.Upload.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.File.Image.Ad.Reply.Upload.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.File.Image.Ad {
    public enum Request {}
}

extension TikTokBusinessContracts1.File.Image.Ad.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var imageIds: JSON.Text<[String]>

        public init(advertiserId: String, imageIds: JSON.Text<[String]>) {
            self.advertiserId = advertiserId
            self.imageIds = imageIds
        }
    }
}

extension TikTokBusinessContracts1.File.Image.Ad.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var imageFile: HTTP.Body.Multipart.File?
        public var advertiserId: String?
        public var fileId: String?
        public var fileName: String?
        public var imageSignature: String?
        public var imageUrl: String?
        public var uploadType: String?

        public init(
            imageFile: HTTP.Body.Multipart.File? = nil,
            advertiserId: String? = nil,
            fileId: String? = nil,
            fileName: String? = nil,
            imageSignature: String? = nil,
            imageUrl: String? = nil,
            uploadType: String? = nil
        ) {
            self.imageFile = imageFile
            self.advertiserId = advertiserId
            self.fileId = fileId
            self.fileName = fileName
            self.imageSignature = imageSignature
            self.imageUrl = imageUrl
            self.uploadType = uploadType
        }
    }
}

extension TikTokBusinessContracts1.File.Image.Ad {
    public enum Reply {}
}

extension TikTokBusinessContracts1.File.Image.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.File.Image.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upload: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.File.Image.Ad.Request.Upload {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            imageFile: files["image_file"]?.first,
            advertiserId: values.advertiserId,
            fileId: values.fileId,
            fileName: values.fileName,
            imageSignature: values.imageSignature,
            imageUrl: values.imageUrl,
            uploadType: values.uploadType
        )
    }

    public var values: Values { .init(advertiserId: advertiserId, fileId: fileId, fileName: fileName, imageSignature: imageSignature, imageUrl: imageUrl, uploadType: uploadType) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["image_file"] = imageFile.map { [$0] }
        return parts
    }
}

extension TikTokBusinessContracts1.File.Image.Ad.Request.Upload {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var advertiserId: String?
        public var fileId: String?
        public var fileName: String?
        public var imageSignature: String?
        public var imageUrl: String?
        public var uploadType: String?

        public init(advertiserId: String? = nil, fileId: String? = nil, fileName: String? = nil, imageSignature: String? = nil, imageUrl: String? = nil, uploadType: String? = nil) {
            self.advertiserId = advertiserId
            self.fileId = fileId
            self.fileName = fileName
            self.imageSignature = imageSignature
            self.imageUrl = imageUrl
            self.uploadType = uploadType
        }
    }
}
