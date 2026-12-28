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

extension TikTokBusinessContracts1.Bc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balance: Balance.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts1.Bc.Balance.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Balance.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Bc.Balance: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Balance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/balance/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Balance.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Balance.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Balance.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Balance {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Balance.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var childBcId: String?

        public init(bcId: String, childBcId: String? = nil) {
            self.bcId = bcId
            self.childBcId = childBcId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Balance {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Balance.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Balance.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Balance.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Balance.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var accountBalance: JSON?
        public var bcId: JSON?
        public var cashBalance: JSON?
        public var currency: JSON?
        public var frozenBalance: JSON?
        public var grantBalance: JSON?
        public var tax: JSON?
        public var validAccountBalance: JSON?
        public var validCashBalance: JSON?
        public var validGrantBalance: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            accountBalance: JSON? = nil,
            bcId: JSON? = nil,
            cashBalance: JSON? = nil,
            currency: JSON? = nil,
            frozenBalance: JSON? = nil,
            grantBalance: JSON? = nil,
            tax: JSON? = nil,
            validAccountBalance: JSON? = nil,
            validCashBalance: JSON? = nil,
            validGrantBalance: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.accountBalance = accountBalance
            self.bcId = bcId
            self.cashBalance = cashBalance
            self.currency = currency
            self.frozenBalance = frozenBalance
            self.grantBalance = grantBalance
            self.tax = tax
            self.validAccountBalance = validAccountBalance
            self.validCashBalance = validCashBalance
            self.validGrantBalance = validGrantBalance
            self.additional = additional
        }
    }
}
