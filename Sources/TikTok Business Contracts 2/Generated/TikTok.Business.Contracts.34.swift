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
    public struct SavedAudience: SavedAudience.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Create
            func delete(_ request: TikTokBusinessContracts2.Dmp.SavedAudience.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Delete
            func list(_ query: TikTokBusinessContracts2.Dmp.SavedAudience.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.SavedAudience.Reply.List
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience: HTTP.Interface {}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/saved_audience/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/saved_audience/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.SavedAudience.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/dmp/saved_audience/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Dmp.SavedAudience.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.SavedAudience.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.SavedAudience.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience {
    public enum Request {}
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var locationIds: [String]
        public var savedAudienceName: String
        public var actions: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions]?
        public var ageGroups: [String]?
        public var audienceIds: [String]?
        public var carrierIds: [String]?
        public var deviceModelIds: [String]?
        public var devicePriceRanges: [Int32]?
        public var excludedAudienceIds: [String]?
        public var gender: TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Gender?
        public var interestCategoryIds: [String]?
        public var interestKeywordIds: [String]?
        public var languages: [String]?
        public var minAndroidVersion: String?
        public var minIosVersion: String?
        public var networkTypes: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.NetworkTypes]?
        public var operatingSystems: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.OperatingSystems]?

        public init(
            advertiserId: String,
            locationIds: [String],
            savedAudienceName: String,
            actions: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions]? = nil,
            ageGroups: [String]? = nil,
            audienceIds: [String]? = nil,
            carrierIds: [String]? = nil,
            deviceModelIds: [String]? = nil,
            devicePriceRanges: [Int32]? = nil,
            excludedAudienceIds: [String]? = nil,
            gender: TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Gender? = nil,
            interestCategoryIds: [String]? = nil,
            interestKeywordIds: [String]? = nil,
            languages: [String]? = nil,
            minAndroidVersion: String? = nil,
            minIosVersion: String? = nil,
            networkTypes: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.NetworkTypes]? = nil,
            operatingSystems: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.OperatingSystems]? = nil
        ) {
            self.advertiserId = advertiserId
            self.locationIds = locationIds
            self.savedAudienceName = savedAudienceName
            self.actions = actions
            self.ageGroups = ageGroups
            self.audienceIds = audienceIds
            self.carrierIds = carrierIds
            self.deviceModelIds = deviceModelIds
            self.devicePriceRanges = devicePriceRanges
            self.excludedAudienceIds = excludedAudienceIds
            self.gender = gender
            self.interestCategoryIds = interestCategoryIds
            self.interestKeywordIds = interestKeywordIds
            self.languages = languages
            self.minAndroidVersion = minAndroidVersion
            self.minIosVersion = minIosVersion
            self.networkTypes = networkTypes
            self.operatingSystems = operatingSystems
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var savedAudienceIds: [String]

        public init(advertiserId: String, savedAudienceIds: [String]) {
            self.advertiserId = advertiserId
            self.savedAudienceIds = savedAudienceIds
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var savedAudienceIds: JSON.Text<[String]>?
        public var page: Int32?
        public var pageSize: Int32?

        public init(advertiserId: String, savedAudienceIds: JSON.Text<[String]>? = nil, page: Int32? = nil, pageSize: Int32? = nil) {
            self.advertiserId = advertiserId
            self.savedAudienceIds = savedAudienceIds
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Reply {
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

extension TikTokBusinessContracts2.Dmp.SavedAudience.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Dmp.SavedAudience.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Dmp.SavedAudience.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions.ActionScene {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATOR_RELATED": .creatorRelated
            case "HASHTAG_RELATED": .hashtagRelated
            case "VIDEO_RELATED": .videoRelated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creatorRelated: "CREATOR_RELATED"
        case .hashtagRelated: "HASHTAG_RELATED"
        case .videoRelated: "VIDEO_RELATED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions.VideoUserActions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMENTED": .commented
            case "FOLLOWING": .following
            case "LIKED": .liked
            case "SHARED": .shared
            case "VIEW_HASHTAG": .viewHashtag
            case "VIEW_HOMEPAGE": .viewHomepage
            case "WATCHED_TO_END": .watchedToEnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commented: "COMMENTED"
        case .following: "FOLLOWING"
        case .liked: "LIKED"
        case .shared: "SHARED"
        case .viewHashtag: "VIEW_HASHTAG"
        case .viewHomepage: "VIEW_HOMEPAGE"
        case .watchedToEnd: "WATCHED_TO_END"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions {
    public enum ActionScene: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creatorRelated
        case hashtagRelated
        case videoRelated
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions {
    public enum VideoUserActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commented
        case following
        case liked
        case shared
        case viewHashtag
        case viewHomepage
        case watchedToEnd
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Gender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENDER_FEMALE": .genderFemale
            case "GENDER_MALE": .genderMale
            case "GENDER_UNLIMITED": .genderUnlimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .genderFemale: "GENDER_FEMALE"
        case .genderMale: "GENDER_MALE"
        case .genderUnlimited: "GENDER_UNLIMITED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.NetworkTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2G": ._2G
            case "3G": ._3G
            case "4G": ._4G
            case "5G": ._5G
            case "UNKNOWN": .unknown
            case "WIFI": .wifi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2G: "2G"
        case ._3G: "3G"
        case ._4G: "4G"
        case ._5G: "5G"
        case .unknown: "UNKNOWN"
        case .wifi: "WIFI"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.OperatingSystems {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "IOS": .ios
            case "PC": .pc
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .ios: "IOS"
        case .pc: "PC"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var actionCategoryIds: [String]?
        public var actionPeriod: Int32?
        public var actionScene: TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions.ActionScene?
        public var videoUserActions: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions.VideoUserActions]?

        public init(
            actionCategoryIds: [String]? = nil,
            actionPeriod: Int32? = nil,
            actionScene: TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions.ActionScene? = nil,
            videoUserActions: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions.VideoUserActions]? = nil
        ) {
            self.actionCategoryIds = actionCategoryIds
            self.actionPeriod = actionPeriod
            self.actionScene = actionScene
            self.videoUserActions = videoUserActions
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genderFemale
        case genderMale
        case genderUnlimited
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create {
    public enum NetworkTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2G
        case _3G
        case _4G
        case _5G
        case unknown
        case wifi
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create {
    public enum OperatingSystems: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case pc
        case unknown
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var savedAudienceId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(savedAudienceId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.savedAudienceId = savedAudienceId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Dmp.SavedAudience.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var pageInfo: JSON?
        public var savedAudiences: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(pageInfo: JSON? = nil, savedAudiences: JSON? = nil, additional: [String: JSON] = [:]) {
            self.pageInfo = pageInfo
            self.savedAudiences = savedAudiences
            self.additional = additional
        }
    }
}
