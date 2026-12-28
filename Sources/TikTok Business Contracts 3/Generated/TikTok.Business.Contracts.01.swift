public import Form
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

extension TikTokBusinessContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Playable: Playable.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: TikTokBusinessContracts3.Playable.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Playable.Reply.Delete
            func get(_ query: TikTokBusinessContracts3.Playable.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Playable.Reply.Get
            func save(_ request: TikTokBusinessContracts3.Playable.Request.Save) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Playable.Reply.Save
            func upload(_ request: TikTokBusinessContracts3.Playable.Request.Upload) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Playable.Reply.Upload
            func validate(_ query: TikTokBusinessContracts3.Playable.Request.ValidateQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Playable.Reply.Validate
        }
    }
}

extension TikTokBusinessContracts3.Playable: HTTP.Interface {}

extension TikTokBusinessContracts3.Playable.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/playable/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.Playable.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Playable.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Playable.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Playable.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/playable/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.Playable.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Playable.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Playable.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Playable.Save: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/playable/save"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.Playable.Request.Save.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Playable.Reply.Save.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Playable.Reply.Save.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Playable.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/playable/upload"
        HTTP.Segment("")
        HTTP.Body.multipart(TikTokBusinessContracts3.Playable.Request.Upload.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Playable.Reply.Upload.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Playable.Reply.Upload.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Playable.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/playable/validate"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts3.Playable.Request.ValidateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.Playable.Reply.Validate.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.Playable.Reply.Validate.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.Playable {
    public enum Request {}
}

extension TikTokBusinessContracts3.Playable.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var playableId: String

        public init(advertiserId: String, playableId: String) {
            self.advertiserId = advertiserId
            self.playableId = playableId
        }
    }
}

extension TikTokBusinessContracts3.Playable.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var playableId: String?
        public var playableUrl: String?
        public var playableName: String?
        public var status: TikTokBusinessContracts3.Playable.Request.GetQuery.Status?
        public var operationStatus: TikTokBusinessContracts3.Playable.Request.GetQuery.OperationStatus?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            advertiserId: String,
            playableId: String? = nil,
            playableUrl: String? = nil,
            playableName: String? = nil,
            status: TikTokBusinessContracts3.Playable.Request.GetQuery.Status? = nil,
            operationStatus: TikTokBusinessContracts3.Playable.Request.GetQuery.OperationStatus? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.advertiserId = advertiserId
            self.playableId = playableId
            self.playableUrl = playableUrl
            self.playableName = playableName
            self.status = status
            self.operationStatus = operationStatus
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts3.Playable.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Save: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var playableId: String
        public var playableName: String

        public init(advertiserId: String, playableId: String, playableName: String) {
            self.advertiserId = advertiserId
            self.playableId = playableId
            self.playableName = playableName
        }
    }
}

extension TikTokBusinessContracts3.Playable.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var advertiserId: String
        public var playablePackage: HTTP.Body.Multipart.File?
        public var fileId: String?
        public var uploadType: TikTokBusinessContracts3.Playable.Request.Upload.Values.UploadType?

        public init(
            advertiserId: String,
            playablePackage: HTTP.Body.Multipart.File? = nil,
            fileId: String? = nil,
            uploadType: TikTokBusinessContracts3.Playable.Request.Upload.Values.UploadType? = nil
        ) {
            self.advertiserId = advertiserId
            self.playablePackage = playablePackage
            self.fileId = fileId
            self.uploadType = uploadType
        }
    }
}

extension TikTokBusinessContracts3.Playable.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ValidateQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var playableId: String

        public init(advertiserId: String, playableId: String) {
            self.advertiserId = advertiserId
            self.playableId = playableId
        }
    }
}

extension TikTokBusinessContracts3.Playable {
    public enum Reply {}
}

extension TikTokBusinessContracts3.Playable.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Playable.Reply.Delete.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Playable.Reply.Delete.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Playable.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Playable.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Playable.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Playable.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Save: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Playable.Reply.Save.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Playable.Reply.Save.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Playable.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upload: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Playable.Reply.Upload.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Playable.Reply.Upload.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Playable.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Validate: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.Playable.Reply.Validate.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.Playable.Reply.Validate.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.Playable.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var playableId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(playableId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.playableId = playableId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.Playable.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Playable.Request.GetQuery.OperationStatus {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Playable.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auditFail = "AUDIT_FAIL"
        case auditSuccess = "AUDIT_SUCCESS"
        case validateFail = "VALIDATE_FAIL"
        case validateSuccess = "VALIDATE_SUCCESS"
        case validating = "VALIDATING"
    }
}

extension TikTokBusinessContracts3.Playable.Request.GetQuery {
    public enum OperationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deleted = "DELETED"
        case saved = "SAVED"
        case uploaded = "UPLOADED"
    }
}

extension TikTokBusinessContracts3.Playable.Reply.Get {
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

extension TikTokBusinessContracts3.Playable.Reply.Save {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var playableId: JSON?
        public var playableName: JSON?
        public var playableOrientation: JSON?
        public var playableUrl: JSON?
        public var status: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(playableId: JSON? = nil, playableName: JSON? = nil, playableOrientation: JSON? = nil, playableUrl: JSON? = nil, status: JSON? = nil, additional: [String: JSON] = [:]) {
            self.playableId = playableId
            self.playableName = playableName
            self.playableOrientation = playableOrientation
            self.playableUrl = playableUrl
            self.status = status
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.Playable.Request.Upload.Values.UploadType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts3.Playable.Request.Upload.Values {
    public enum UploadType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case uploadByFile = "UPLOAD_BY_FILE"
        case uploadByUrl = "UPLOAD_BY_URL"
        case uploadByFileId = "UPLOAD_BY_FILE_ID"
        case uploadByVideoId = "UPLOAD_BY_VIDEO_ID"
        case uploadByTiktokItemId = "UPLOAD_BY_TIKTOK_ITEM_ID"
    }
}

extension TikTokBusinessContracts3.Playable.Request.Upload {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(advertiserId: values.advertiserId, playablePackage: files["playable_package"]?.first, fileId: values.fileId, uploadType: values.uploadType)
    }

    public var values: Values { .init(advertiserId: advertiserId, fileId: fileId, uploadType: uploadType) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["playable_package"] = playablePackage.map { [$0] }
        return parts
    }
}

extension TikTokBusinessContracts3.Playable.Request.Upload {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var fileId: String?
        public var uploadType: TikTokBusinessContracts3.Playable.Request.Upload.Values.UploadType?

        public init(advertiserId: String, fileId: String? = nil, uploadType: TikTokBusinessContracts3.Playable.Request.Upload.Values.UploadType? = nil) {
            self.advertiserId = advertiserId
            self.fileId = fileId
            self.uploadType = uploadType
        }
    }
}

extension TikTokBusinessContracts3.Playable.Reply.Upload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var taskId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(taskId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.taskId = taskId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts3.Playable.Reply.Validate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var failMessage: JSON?
        public var playableId: JSON?
        public var playableOrientation: JSON?
        public var playableUrl: JSON?
        public var status: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(failMessage: JSON? = nil, playableId: JSON? = nil, playableOrientation: JSON? = nil, playableUrl: JSON? = nil, status: JSON? = nil, additional: [String: JSON] = [:]) {
            self.failMessage = failMessage
            self.playableId = playableId
            self.playableOrientation = playableOrientation
            self.playableUrl = playableUrl
            self.status = status
            self.additional = additional
        }
    }
}
