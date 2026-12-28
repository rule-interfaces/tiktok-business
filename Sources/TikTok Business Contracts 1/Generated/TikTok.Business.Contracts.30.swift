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

extension TikTokBusinessContracts1.Campaign {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(_ request: TikTokBusinessContracts1.Campaign.Status.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.Status.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Campaign.Status: HTTP.Interface {}

extension TikTokBusinessContracts1.Campaign.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/campaign/status/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Campaign.Status.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.Status.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.Status.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.Status {
    public enum Request {}
}

extension TikTokBusinessContracts1.Campaign.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String?
        public var campaignIds: [String]?
        public var operationStatus: String?
        public var postbackWindowMode: String?

        public init(advertiserId: String? = nil, campaignIds: [String]? = nil, operationStatus: String? = nil, postbackWindowMode: String? = nil) {
            self.advertiserId = advertiserId
            self.campaignIds = campaignIds
            self.operationStatus = operationStatus
            self.postbackWindowMode = postbackWindowMode
        }
    }
}

extension TikTokBusinessContracts1.Campaign.Status {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Campaign.Status.Reply {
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
