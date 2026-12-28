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

extension TikTokBusinessContracts1.Advertiser {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balance: Balance.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts1.Advertiser.Balance.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Advertiser.Balance.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Advertiser.Balance: HTTP.Interface {}

extension TikTokBusinessContracts1.Advertiser.Balance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/advertiser/balance/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Advertiser.Balance.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Advertiser.Balance.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Advertiser.Balance.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Advertiser.Balance {
    public enum Request {}
}

extension TikTokBusinessContracts1.Advertiser.Balance.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var childBcId: String?
        public var filtering: JSON.Text<JSON>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(bcId: String, childBcId: String? = nil, filtering: JSON.Text<JSON>? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.bcId = bcId
            self.childBcId = childBcId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Advertiser.Balance {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Advertiser.Balance.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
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
