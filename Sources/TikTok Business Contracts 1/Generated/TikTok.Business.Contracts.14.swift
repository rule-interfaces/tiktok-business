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

extension TikTokBusinessContracts1.Bc.Asset {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Member: Member.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Member.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Member: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Asset.Member.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/asset/member/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Asset.Member.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Asset.Member.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Member {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Asset.Member.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var assetType: TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery.AssetType
        public var assetId: String
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            bcId: String,
            assetType: TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery.AssetType,
            assetId: String,
            filtering: JSON.Text<TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.bcId = bcId
            self.assetType = assetType
            self.assetId = assetId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Member {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Asset.Member.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Asset.Member.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Asset.Member.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery.AssetType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery {
    public enum AssetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case advertiser = "ADVERTISER"
        case catalog = "CATALOG"
        case lead = "LEAD"
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var keyword: String?

        public init(keyword: String? = nil) {
            self.keyword = keyword
        }
    }
}

extension TikTokBusinessContracts1.Bc.Asset.Member.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}
