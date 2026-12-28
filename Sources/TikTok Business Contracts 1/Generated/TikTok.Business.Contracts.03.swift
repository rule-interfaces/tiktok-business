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

extension TikTokBusinessContracts1.Ad {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(_ request: TikTokBusinessContracts1.Ad.Status.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Status.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Ad.Status: HTTP.Interface {}

extension TikTokBusinessContracts1.Ad.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/ad/status/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Ad.Status.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Ad.Status.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Ad.Status.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Ad.Status {
    public enum Request {}
}

extension TikTokBusinessContracts1.Ad.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var operationStatus: String
        public var acoAdIds: [String]?
        public var adIds: [String]?

        public init(advertiserId: String, operationStatus: String, acoAdIds: [String]? = nil, adIds: [String]? = nil) {
            self.advertiserId = advertiserId
            self.operationStatus = operationStatus
            self.acoAdIds = acoAdIds
            self.adIds = adIds
        }
    }
}

extension TikTokBusinessContracts1.Ad.Status {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Ad.Status.Reply {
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
