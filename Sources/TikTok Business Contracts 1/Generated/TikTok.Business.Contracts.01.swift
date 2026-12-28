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

extension TikTokBusinessContracts1.Ad.Aco {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MaterialStatus: MaterialStatus.Interface, Sendable {
        public protocol Interface {
            func update(_ request: TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.MaterialStatus: HTTP.Interface {}

extension TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/ad/aco/material_status/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Ad.Aco.MaterialStatus {
    public enum Request {}
}

extension TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var adGroupId: String
        public var advertiserId: String
        public var materialIds: [String]
        public var materialStatus: String

        public init(adGroupId: String, advertiserId: String, materialIds: [String], materialStatus: String) {
            self.adGroupId = adGroupId
            self.advertiserId = advertiserId
            self.materialIds = materialIds
            self.materialStatus = materialStatus
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.MaterialStatus {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Reply {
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
