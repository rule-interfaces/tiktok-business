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

extension TikTokBusinessContracts2.Creative {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShareableLink: ShareableLink.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TikTokBusinessContracts2.Creative.ShareableLink.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.ShareableLink.Reply.Create
        }
    }
}

extension TikTokBusinessContracts2.Creative.ShareableLink: HTTP.Interface {}

extension TikTokBusinessContracts2.Creative.ShareableLink.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/creative/shareable_link/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Creative.ShareableLink.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Creative.ShareableLink.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Creative.ShareableLink.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Creative.ShareableLink {
    public enum Request {}
}

extension TikTokBusinessContracts2.Creative.ShareableLink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sharedAssets: [TikTokBusinessContracts2.Creative.ShareableLink.Request.Create.SharedAssets]
        public var sharer: String

        public init(sharedAssets: [TikTokBusinessContracts2.Creative.ShareableLink.Request.Create.SharedAssets], sharer: String) {
            self.sharedAssets = sharedAssets
            self.sharer = sharer
        }
    }
}

extension TikTokBusinessContracts2.Creative.ShareableLink {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Creative.ShareableLink.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Creative.ShareableLink.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Creative.ShareableLink.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Creative.ShareableLink.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedAssets: Hashable, Sendable, JSON.Coded {
        public var assetId: String?
        public var assetName: String?

        public init(assetId: String? = nil, assetName: String? = nil) {
            self.assetId = assetId
            self.assetName = assetName
        }
    }
}

extension TikTokBusinessContracts2.Creative.ShareableLink.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var shareableLink: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(shareableLink: JSON? = nil, additional: [String: JSON] = [:]) {
            self.shareableLink = shareableLink
            self.additional = additional
        }
    }
}
