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

extension TikTokBusinessContracts2.Dmp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomAudience: CustomAudience.Interface, Sendable {
        public protocol Interface {
            var apply: TikTokBusinessContracts2.Dmp.CustomAudience.Apply { get }
            var file: TikTokBusinessContracts2.Dmp.CustomAudience.File { get }
            var lookalike: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike { get }
            var rule: TikTokBusinessContracts2.Dmp.CustomAudience.Rule { get }
            var share: TikTokBusinessContracts2.Dmp.CustomAudience.Share { get }
            func create(_ request: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Create
            func delete(_ request: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Delete
            func get(_ query: TikTokBusinessContracts2.Dmp.CustomAudience.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Get
            func list(_ query: TikTokBusinessContracts2.Dmp.CustomAudience.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Reply.List
            func update(_ request: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience: HTTP.Interface {}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/custom_audience/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/custom_audience/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.CustomAudience.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/dmp/custom_audience/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Dmp.CustomAudience.Request.GetQuery.self).minimum(1, "custom_audience_ids") { $0.customAudienceIds.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/dmp/custom_audience/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Dmp.CustomAudience.Request.ListQuery.self).minimum(1, "custom_audience_ids") { $0.customAudienceIds?.value.count }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/custom_audience/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience {
    public enum Request {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var calculateType: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create.CalculateType
        public var customAudienceName: String
        public var filePaths: [String]
        public var audienceEnhancement: Bool?
        public var audienceSubType: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create.AudienceSubType?
        public var retentionInDays: Int32?

        public init(
            advertiserId: String,
            calculateType: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create.CalculateType,
            customAudienceName: String,
            filePaths: [String],
            audienceEnhancement: Bool? = nil,
            audienceSubType: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create.AudienceSubType? = nil,
            retentionInDays: Int32? = nil
        ) {
            self.advertiserId = advertiserId
            self.calculateType = calculateType
            self.customAudienceName = customAudienceName
            self.filePaths = filePaths
            self.audienceEnhancement = audienceEnhancement
            self.audienceSubType = audienceSubType
            self.retentionInDays = retentionInDays
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var customAudienceIds: [String]

        public init(advertiserId: String, customAudienceIds: [String]) {
            self.advertiserId = advertiserId
            self.customAudienceIds = customAudienceIds
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var customAudienceIds: JSON.Text<[String]>
        public var historySize: Int32?

        public init(advertiserId: String, customAudienceIds: JSON.Text<[String]>, historySize: Int32? = nil) {
            self.advertiserId = advertiserId
            self.customAudienceIds = customAudienceIds
            self.historySize = historySize
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var customAudienceIds: JSON.Text<[String]>?
        public var page: Int32?
        public var pageSize: Int32?

        public init(advertiserId: String, customAudienceIds: JSON.Text<[String]>? = nil, page: Int32? = nil, pageSize: Int32? = nil) {
            self.advertiserId = advertiserId
            self.customAudienceIds = customAudienceIds
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var customAudienceId: String
        public var action: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update.Action?
        public var audienceEnhancement: Bool?
        public var audienceSubType: String?
        public var contextInfo: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update.ContextInfo?
        public var customAudienceName: String?
        public var filePaths: [String]?

        public init(
            advertiserId: String,
            customAudienceId: String,
            action: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update.Action? = nil,
            audienceEnhancement: Bool? = nil,
            audienceSubType: String? = nil,
            contextInfo: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update.ContextInfo? = nil,
            customAudienceName: String? = nil,
            filePaths: [String]? = nil
        ) {
            self.advertiserId = advertiserId
            self.customAudienceId = customAudienceId
            self.action = action
            self.audienceEnhancement = audienceEnhancement
            self.audienceSubType = audienceSubType
            self.contextInfo = contextInfo
            self.customAudienceName = customAudienceName
            self.filePaths = filePaths
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Reply {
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

extension TikTokBusinessContracts2.Dmp.CustomAudience.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Dmp.CustomAudience.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Dmp.CustomAudience.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Reply {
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

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create.AudienceSubType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NORMAL": .normal
            case "REACH_FREQUENCY": .reachFrequency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "NORMAL"
        case .reachFrequency: "REACH_FREQUENCY"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create.CalculateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL_SHA256": .emailSha256
            case "FIRST_MD5": .firstMd5
            case "FIRST_SHA256": .firstSha256
            case "GAID_MD5": .gaidMd5
            case "GAID_SHA256": .gaidSha256
            case "IDFA_MD5": .idfaMd5
            case "IDFA_SHA256": .idfaSha256
            case "MULTIPLE_TYPES": .multipleTypes
            case "PHONE_SHA256": .phoneSha256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailSha256: "EMAIL_SHA256"
        case .firstMd5: "FIRST_MD5"
        case .firstSha256: "FIRST_SHA256"
        case .gaidMd5: "GAID_MD5"
        case .gaidSha256: "GAID_SHA256"
        case .idfaMd5: "IDFA_MD5"
        case .idfaSha256: "IDFA_SHA256"
        case .multipleTypes: "MULTIPLE_TYPES"
        case .phoneSha256: "PHONE_SHA256"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create {
    public enum AudienceSubType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case reachFrequency
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create {
    public enum CalculateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailSha256
        case firstMd5
        case firstSha256
        case gaidMd5
        case gaidSha256
        case idfaMd5
        case idfaSha256
        case multipleTypes
        case phoneSha256
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var customAudienceId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(customAudienceId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.customAudienceId = customAudienceId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Get {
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

extension TikTokBusinessContracts2.Dmp.CustomAudience.Reply.List {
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

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REPLACE": .replace
            case "APPEND": .append
            case "REMOVE": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .replace: "REPLACE"
        case .append: "APPEND"
        case .remove: "REMOVE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case append
        case remove
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextInfo: Hashable, Sendable, JSON.Coded {
        public var coreUserId: Int64?

        public init(coreUserId: Int64? = nil) {
            self.coreUserId = coreUserId
        }
    }
}
