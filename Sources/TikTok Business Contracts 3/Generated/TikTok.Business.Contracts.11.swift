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

extension TikTokBusinessContracts3.SmartPlus.Campaign {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(
                _ request: TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update
            ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Campaign.Status.Reply.Update
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status: HTTP.Interface {}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/smart_plus/campaign/status/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts3.SmartPlus.Campaign.Status.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts3.SmartPlus.Campaign.Status.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status {
    public enum Request {}
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var campaignIds: [String]
        public var operationStatus: TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update.OperationStatus
        public var postbackWindowMode: TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update.PostbackWindowMode?

        public init(
            advertiserId: String,
            campaignIds: [String],
            operationStatus: TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update.OperationStatus,
            postbackWindowMode: TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update.PostbackWindowMode? = nil
        ) {
            self.advertiserId = advertiserId
            self.campaignIds = campaignIds
            self.operationStatus = operationStatus
            self.postbackWindowMode = postbackWindowMode
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status {
    public enum Reply {}
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts3.SmartPlus.Campaign.Status.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts3.SmartPlus.Campaign.Status.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update.OperationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETE": .delete
            case "DISABLE": .disable
            case "ENABLE": .enable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delete: "DELETE"
        case .disable: "DISABLE"
        case .enable: "ENABLE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update.PostbackWindowMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POSTBACK_WINDOW_MODE1": .postbackWindowMode1
            case "POSTBACK_WINDOW_MODE2": .postbackWindowMode2
            case "POSTBACK_WINDOW_MODE3": .postbackWindowMode3
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postbackWindowMode1: "POSTBACK_WINDOW_MODE1"
        case .postbackWindowMode2: "POSTBACK_WINDOW_MODE2"
        case .postbackWindowMode3: "POSTBACK_WINDOW_MODE3"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update {
    public enum OperationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delete
        case disable
        case enable
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update {
    public enum PostbackWindowMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postbackWindowMode1
        case postbackWindowMode2
        case postbackWindowMode3
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts3.SmartPlus.Campaign.Status.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var campaignList: JSON?
        public var errorList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(campaignList: JSON? = nil, errorList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.campaignList = campaignList
            self.errorList = errorList
            self.additional = additional
        }
    }
}
