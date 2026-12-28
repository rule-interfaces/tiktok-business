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
    public struct Asset: Asset.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: TikTokBusinessContracts2.Creative.Asset.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Asset.Reply.Delete
            func share(_ request: TikTokBusinessContracts2.Creative.Asset.Request.Share) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Asset.Reply.Share
        }
    }
}

extension TikTokBusinessContracts2.Creative.Asset: HTTP.Interface {}

extension TikTokBusinessContracts2.Creative.Asset.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/creative/asset/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Creative.Asset.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Creative.Asset.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Creative.Asset.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Creative.Asset.Share: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/creative/asset/share"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Creative.Asset.Request.Share.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Creative.Asset.Reply.Share.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Creative.Asset.Reply.Share.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Creative.Asset {
    public enum Request {}
}

extension TikTokBusinessContracts2.Creative.Asset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var imageIds: [String]?
        public var videoIds: [String]?

        public init(advertiserId: String, imageIds: [String]? = nil, videoIds: [String]? = nil) {
            self.advertiserId = advertiserId
            self.imageIds = imageIds
            self.videoIds = videoIds
        }
    }
}

extension TikTokBusinessContracts2.Creative.Asset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Share: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var materialIds: [String]
        public var sharedAdvertiserIds: [String]
        public var assetType: TikTokBusinessContracts2.Creative.Asset.Request.Share.AssetType?

        public init(advertiserId: String, materialIds: [String], sharedAdvertiserIds: [String], assetType: TikTokBusinessContracts2.Creative.Asset.Request.Share.AssetType? = nil) {
            self.advertiserId = advertiserId
            self.materialIds = materialIds
            self.sharedAdvertiserIds = sharedAdvertiserIds
            self.assetType = assetType
        }
    }
}

extension TikTokBusinessContracts2.Creative.Asset {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Creative.Asset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Creative.Asset.Reply.Delete.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Creative.Asset.Reply.Delete.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Asset.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Share: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Creative.Asset.Reply.Share.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Creative.Asset.Reply.Share.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Asset.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var failedImageIds: JSON?
        public var failedVideoIds: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(failedImageIds: JSON? = nil, failedVideoIds: JSON? = nil, additional: [String: JSON] = [:]) {
            self.failedImageIds = failedImageIds
            self.failedVideoIds = failedVideoIds
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Creative.Asset.Request.Share.AssetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VIDEO": .video
            case "IMAGE": .image
            case "MUSIC": .music
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .video: "VIDEO"
        case .image: "IMAGE"
        case .music: "MUSIC"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Asset.Request.Share {
    public enum AssetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case video
        case image
        case music
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Asset.Reply.Share {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var failedInfos: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(failedInfos: JSON? = nil, additional: [String: JSON] = [:]) {
            self.failedInfos = failedInfos
            self.additional = additional
        }
    }
}
