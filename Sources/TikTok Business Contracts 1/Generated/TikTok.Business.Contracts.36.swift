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

extension TikTokBusinessContracts1.File.Video {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ad: Ad.Interface, Sendable {
        public protocol Interface {
            func info(_ query: TikTokBusinessContracts1.File.Video.Ad.Request.InfoQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.File.Video.Ad.Reply.Info
            func search(_ query: TikTokBusinessContracts1.File.Video.Ad.Request.SearchQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.File.Video.Ad.Reply.Search
            func upload(_ request: TikTokBusinessContracts1.File.Video.Ad.Request.Upload) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.File.Video.Ad.Reply.Upload
        }
    }
}

extension TikTokBusinessContracts1.File.Video.Ad: HTTP.Interface {}

extension TikTokBusinessContracts1.File.Video.Ad.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/file/video/ad/info"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.File.Video.Ad.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.File.Video.Ad.Reply.Info.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.File.Video.Ad.Reply.Info.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.File.Video.Ad.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/file/video/ad/search"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.File.Video.Ad.Request.SearchQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.File.Video.Ad.Reply.Search.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.File.Video.Ad.Reply.Search.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.File.Video.Ad.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/file/video/ad/upload"
        HTTP.Segment("")
        HTTP.Body.multipart(TikTokBusinessContracts1.File.Video.Ad.Request.Upload.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.File.Video.Ad.Reply.Upload.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.File.Video.Ad.Reply.Upload.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.File.Video.Ad {
    public enum Request {}
}

extension TikTokBusinessContracts1.File.Video.Ad.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var videoIds: JSON.Text<[String]>

        public init(advertiserId: String, videoIds: JSON.Text<[String]>) {
            self.advertiserId = advertiserId
            self.videoIds = videoIds
        }
    }
}

extension TikTokBusinessContracts1.File.Video.Ad.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var filtering: JSON.Text<TikTokBusinessContracts1.File.Video.Ad.Request.SearchQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(advertiserId: String, filtering: JSON.Text<TikTokBusinessContracts1.File.Video.Ad.Request.SearchQuery.Filtering>? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.advertiserId = advertiserId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.File.Video.Ad.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var videoFile: HTTP.Body.Multipart.File?
        public var advertiserId: String?
        public var autoBindEnabled: Bool?
        public var autoFixEnabled: Bool?
        public var fileId: String?
        public var fileName: String?
        public var flawDetect: Bool?
        public var isThirdParty: Bool?
        public var uploadType: String?
        public var videoId: String?
        public var videoSignature: String?
        public var videoUrl: String?

        public init(
            videoFile: HTTP.Body.Multipart.File? = nil,
            advertiserId: String? = nil,
            autoBindEnabled: Bool? = nil,
            autoFixEnabled: Bool? = nil,
            fileId: String? = nil,
            fileName: String? = nil,
            flawDetect: Bool? = nil,
            isThirdParty: Bool? = nil,
            uploadType: String? = nil,
            videoId: String? = nil,
            videoSignature: String? = nil,
            videoUrl: String? = nil
        ) {
            self.videoFile = videoFile
            self.advertiserId = advertiserId
            self.autoBindEnabled = autoBindEnabled
            self.autoFixEnabled = autoFixEnabled
            self.fileId = fileId
            self.fileName = fileName
            self.flawDetect = flawDetect
            self.isThirdParty = isThirdParty
            self.uploadType = uploadType
            self.videoId = videoId
            self.videoSignature = videoSignature
            self.videoUrl = videoUrl
        }
    }
}

extension TikTokBusinessContracts1.File.Video.Ad {
    public enum Reply {}
}

extension TikTokBusinessContracts1.File.Video.Ad.Reply {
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

extension TikTokBusinessContracts1.File.Video.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.File.Video.Ad.Reply {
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

extension TikTokBusinessContracts1.File.Video.Ad.Request.SearchQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var displayable: Bool?
        public var height: Int64?
        public var materialIds: [String]?
        public var ratio: [Double]?
        public var videoIds: [String]?
        public var width: Int64?

        public init(displayable: Bool? = nil, height: Int64? = nil, materialIds: [String]? = nil, ratio: [Double]? = nil, videoIds: [String]? = nil, width: Int64? = nil) {
            self.displayable = displayable
            self.height = height
            self.materialIds = materialIds
            self.ratio = ratio
            self.videoIds = videoIds
            self.width = width
        }
    }
}

extension TikTokBusinessContracts1.File.Video.Ad.Request.Upload {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            videoFile: files["video_file"]?.first,
            advertiserId: values.advertiserId,
            autoBindEnabled: values.autoBindEnabled,
            autoFixEnabled: values.autoFixEnabled,
            fileId: values.fileId,
            fileName: values.fileName,
            flawDetect: values.flawDetect,
            isThirdParty: values.isThirdParty,
            uploadType: values.uploadType,
            videoId: values.videoId,
            videoSignature: values.videoSignature,
            videoUrl: values.videoUrl
        )
    }

    public var values: Values {
        .init(
            advertiserId: advertiserId,
            autoBindEnabled: autoBindEnabled,
            autoFixEnabled: autoFixEnabled,
            fileId: fileId,
            fileName: fileName,
            flawDetect: flawDetect,
            isThirdParty: isThirdParty,
            uploadType: uploadType,
            videoId: videoId,
            videoSignature: videoSignature,
            videoUrl: videoUrl
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["video_file"] = videoFile.map { [$0] }
        return parts
    }
}

extension TikTokBusinessContracts1.File.Video.Ad.Request.Upload {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var advertiserId: String?
        public var autoBindEnabled: Bool?
        public var autoFixEnabled: Bool?
        public var fileId: String?
        public var fileName: String?
        public var flawDetect: Bool?
        public var isThirdParty: Bool?
        public var uploadType: String?
        public var videoId: String?
        public var videoSignature: String?
        public var videoUrl: String?

        public init(
            advertiserId: String? = nil,
            autoBindEnabled: Bool? = nil,
            autoFixEnabled: Bool? = nil,
            fileId: String? = nil,
            fileName: String? = nil,
            flawDetect: Bool? = nil,
            isThirdParty: Bool? = nil,
            uploadType: String? = nil,
            videoId: String? = nil,
            videoSignature: String? = nil,
            videoUrl: String? = nil
        ) {
            self.advertiserId = advertiserId
            self.autoBindEnabled = autoBindEnabled
            self.autoFixEnabled = autoFixEnabled
            self.fileId = fileId
            self.fileName = fileName
            self.flawDetect = flawDetect
            self.isThirdParty = isThirdParty
            self.uploadType = uploadType
            self.videoId = videoId
            self.videoSignature = videoSignature
            self.videoUrl = videoUrl
        }
    }
}
