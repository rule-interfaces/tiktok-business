public import Form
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

extension TikTokBusinessContracts2.Catalog.Set {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductValue: ProductValue.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts2.Catalog.Set.ProductValue.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Set.ProductValue.Reply.Get
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set.ProductValue: HTTP.Interface {}

extension TikTokBusinessContracts2.Catalog.Set.ProductValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/catalog/set/product/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Catalog.Set.ProductValue.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Set.ProductValue.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Set.ProductValue.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Set.ProductValue {
    public enum Request {}
}

extension TikTokBusinessContracts2.Catalog.Set.ProductValue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var catalogId: String
        public var productSetId: String
        public var page: Int64?
        public var pageSize: Int64?

        public init(bcId: String, catalogId: String, productSetId: String, page: Int64? = nil, pageSize: Int64? = nil) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.productSetId = productSetId
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set.ProductValue {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Catalog.Set.ProductValue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Set.ProductValue.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Set.ProductValue.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Set.ProductValue.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var catalogId: JSON?
        public var pageInfo: JSON?
        public var productCount: JSON?
        public var productSetId: JSON?
        public var products: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(catalogId: JSON? = nil, pageInfo: JSON? = nil, productCount: JSON? = nil, productSetId: JSON? = nil, products: JSON? = nil, additional: [String: JSON] = [:]) {
            self.catalogId = catalogId
            self.pageInfo = pageInfo
            self.productCount = productCount
            self.productSetId = productSetId
            self.products = products
            self.additional = additional
        }
    }
}
