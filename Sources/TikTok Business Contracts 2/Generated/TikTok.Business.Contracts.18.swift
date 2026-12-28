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

extension TikTokBusinessContracts2.Comment {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(_ request: TikTokBusinessContracts2.Comment.Status.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Status.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.Comment.Status: HTTP.Interface {}

extension TikTokBusinessContracts2.Comment.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/comment/status/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Comment.Status.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Comment.Status.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Comment.Status.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Comment.Status {
    public enum Request {}
}

extension TikTokBusinessContracts2.Comment.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var commentIds: [String]
        public var operation: TikTokBusinessContracts2.Comment.Status.Request.Update.Operation
        public var adType: TikTokBusinessContracts2.Comment.Status.Request.Update.AdType?

        public init(
            advertiserId: String,
            commentIds: [String],
            operation: TikTokBusinessContracts2.Comment.Status.Request.Update.Operation,
            adType: TikTokBusinessContracts2.Comment.Status.Request.Update.AdType? = nil
        ) {
            self.advertiserId = advertiserId
            self.commentIds = commentIds
            self.operation = operation
            self.adType = adType
        }
    }
}

extension TikTokBusinessContracts2.Comment.Status {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Comment.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Comment.Status.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Comment.Status.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Comment.Status.Request.Update.AdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BIDDING": .bidding
            case "BRAND": .brand
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bidding: "BIDDING"
        case .brand: "BRAND"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Comment.Status.Request.Update.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIDDEN": .hidden
            case "PUBLIC": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hidden: "HIDDEN"
        case .`public`: "PUBLIC"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Comment.Status.Request.Update {
    public enum AdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bidding
        case brand
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Status.Request.Update {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hidden
        case `public`
        case other(String)
    }
}

extension TikTokBusinessContracts2.Comment.Status.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var extra: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(extra: JSON? = nil, additional: [String: JSON] = [:]) {
            self.extra = extra
            self.additional = additional
        }
    }
}
