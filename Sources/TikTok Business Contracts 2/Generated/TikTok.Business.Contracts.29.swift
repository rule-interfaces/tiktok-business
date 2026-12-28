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

extension TikTokBusinessContracts2.Dmp.CustomAudience {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct File: File.Interface, Sendable {
        public protocol Interface {
            func upload(
                _ request: TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.File.Reply.Upload
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File: HTTP.Interface {}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/custom_audience/file/upload"
        HTTP.Segment("")
        HTTP.Body.multipart(TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.File.Reply.Upload.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.File.Reply.Upload.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File {
    public enum Request {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var advertiserId: String
        public var calculateType: TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload.Values.CalculateType
        public var fileSignature: String
        public var name: String?

        public init(
            file: HTTP.Body.Multipart.File,
            advertiserId: String,
            calculateType: TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload.Values.CalculateType,
            fileSignature: String,
            name: String? = nil
        ) {
            self.file = file
            self.advertiserId = advertiserId
            self.calculateType = calculateType
            self.fileSignature = fileSignature
            self.name = name
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upload: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Dmp.CustomAudience.File.Reply.Upload.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Dmp.CustomAudience.File.Reply.Upload.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload.Values.CalculateType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload.Values {
    public enum CalculateType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case emailSha256 = "EMAIL_SHA256"
        case firstMd5 = "FIRST_MD5"
        case firstSha256 = "FIRST_SHA256"
        case gaidMd5 = "GAID_MD5"
        case gaidSha256 = "GAID_SHA256"
        case idfaMd5 = "IDFA_MD5"
        case idfaSha256 = "IDFA_SHA256"
        case maidMd5 = "MAID_MD5"
        case maidSha256 = "MAID_SHA256"
        case multipleTypes = "MULTIPLE_TYPES"
        case phoneSha256 = "PHONE_SHA256"
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, advertiserId: values.advertiserId, calculateType: values.calculateType, fileSignature: values.fileSignature, name: values.name)
    }

    public var values: Values { .init(advertiserId: advertiserId, calculateType: calculateType, fileSignature: fileSignature, name: name) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var calculateType: TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload.Values.CalculateType
        public var fileSignature: String
        public var name: String?

        public init(advertiserId: String, calculateType: TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload.Values.CalculateType, fileSignature: String, name: String? = nil) {
            self.advertiserId = advertiserId
            self.calculateType = calculateType
            self.fileSignature = fileSignature
            self.name = name
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.File.Reply.Upload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var filePath: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(filePath: JSON? = nil, additional: [String: JSON] = [:]) {
            self.filePath = filePath
            self.additional = additional
        }
    }
}
