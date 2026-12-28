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
    public struct Image: Image.Interface, Sendable {
        public protocol Interface {
            func edit(_ request: TikTokBusinessContracts2.Creative.Image.Request.Edit) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Image.Reply.Edit
        }
    }
}

extension TikTokBusinessContracts2.Creative.Image: HTTP.Interface {}

extension TikTokBusinessContracts2.Creative.Image.Edit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/creative/image/edit"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Creative.Image.Request.Edit.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Creative.Image.Reply.Edit.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Creative.Image.Reply.Edit.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Creative.Image {
    public enum Request {}
}

extension TikTokBusinessContracts2.Creative.Image.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Edit: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var height: Int64
        public var imageId: String
        public var width: Int64
        public var editMethod: TikTokBusinessContracts2.Creative.Image.Request.Edit.EditMethod?
        public var imageName: String?

        public init(advertiserId: String, height: Int64, imageId: String, width: Int64, editMethod: TikTokBusinessContracts2.Creative.Image.Request.Edit.EditMethod? = nil, imageName: String? = nil) {
            self.advertiserId = advertiserId
            self.height = height
            self.imageId = imageId
            self.width = width
            self.editMethod = editMethod
            self.imageName = imageName
        }
    }
}

extension TikTokBusinessContracts2.Creative.Image {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Creative.Image.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Edit: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Creative.Image.Reply.Edit.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Creative.Image.Reply.Edit.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Image.Request.Edit.EditMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fix_size": .fixSize
            case "only_gauss_pad": .onlyGaussPad
            case "gauss_padding_reserve_score": .gaussPaddingReserveScore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixSize: "fix_size"
        case .onlyGaussPad: "only_gauss_pad"
        case .gaussPaddingReserveScore: "gauss_padding_reserve_score"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Image.Request.Edit {
    public enum EditMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixSize
        case onlyGaussPad
        case gaussPaddingReserveScore
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Image.Reply.Edit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createTime: JSON?
        public var displayable: JSON?
        public var fileName: JSON?
        public var format: JSON?
        public var height: JSON?
        public var imageId: JSON?
        public var imageUrl: JSON?
        public var isCarouselUsable: JSON?
        public var materialId: JSON?
        public var modifyTime: JSON?
        public var signature: JSON?
        public var size: JSON?
        public var width: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            createTime: JSON? = nil,
            displayable: JSON? = nil,
            fileName: JSON? = nil,
            format: JSON? = nil,
            height: JSON? = nil,
            imageId: JSON? = nil,
            imageUrl: JSON? = nil,
            isCarouselUsable: JSON? = nil,
            materialId: JSON? = nil,
            modifyTime: JSON? = nil,
            signature: JSON? = nil,
            size: JSON? = nil,
            width: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.createTime = createTime
            self.displayable = displayable
            self.fileName = fileName
            self.format = format
            self.height = height
            self.imageId = imageId
            self.imageUrl = imageUrl
            self.isCarouselUsable = isCarouselUsable
            self.materialId = materialId
            self.modifyTime = modifyTime
            self.signature = signature
            self.size = size
            self.width = width
            self.additional = additional
        }
    }
}
