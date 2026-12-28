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

extension TikTokBusinessContracts2.Dmp.CustomAudience {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lookalike: Lookalike.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Create
            func update(
                _ request: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Update
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike: HTTP.Interface {}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/custom_audience/lookalike/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/dmp/custom_audience/lookalike/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike {
    public enum Request {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var customAudienceName: String
        public var lookalikeSpec: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec

        public init(advertiserId: String, customAudienceName: String, lookalikeSpec: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec) {
            self.advertiserId = advertiserId
            self.customAudienceName = customAudienceName
            self.lookalikeSpec = lookalikeSpec
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var customAudienceIds: [String]

        public init(advertiserId: String, customAudienceIds: [String]) {
            self.advertiserId = advertiserId
            self.customAudienceIds = customAudienceIds
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply {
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

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec.AudienceSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BALANCED": .balanced
            case "BROAD": .broad
            case "NARROW": .narrow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balanced: "BALANCED"
        case .broad: "BROAD"
        case .narrow: "NARROW"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec.MobileOs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "ANDROID": .android
            case "IOS": .ios
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .android: "ANDROID"
        case .ios: "IOS"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec {
    public enum AudienceSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balanced
        case broad
        case narrow
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec {
    public enum MobileOs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case android
        case ios
        case other(String)
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookalikeSpec: Hashable, Sendable, JSON.Coded {
        public var audienceSize: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec.AudienceSize
        public var includeSource: Bool
        public var locationIds: [String]
        public var mobileOs: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec.MobileOs
        public var placements: [String]
        public var sourceAudienceId: String

        public init(
            audienceSize: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec.AudienceSize,
            includeSource: Bool,
            locationIds: [String],
            mobileOs: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec.MobileOs,
            placements: [String],
            sourceAudienceId: String
        ) {
            self.audienceSize = audienceSize
            self.includeSource = includeSource
            self.locationIds = locationIds
            self.mobileOs = mobileOs
            self.placements = placements
            self.sourceAudienceId = sourceAudienceId
        }
    }
}

extension TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Create {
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
