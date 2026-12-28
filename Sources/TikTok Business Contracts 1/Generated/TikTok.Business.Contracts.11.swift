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

extension TikTokBusinessContracts1.Bc.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transaction: Transaction.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Account.Transaction.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Bc.Account.Transaction: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Account.Transaction.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/account/transaction/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Account.Transaction.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Account.Transaction.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Account.Transaction {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Account.Transaction.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String?
        public var childBcId: String?
        public var transactionLevel: TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery.TransactionLevel?
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            bcId: String? = nil,
            childBcId: String? = nil,
            transactionLevel: TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery.TransactionLevel? = nil,
            filtering: JSON.Text<TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.bcId = bcId
            self.childBcId = childBcId
            self.transactionLevel = transactionLevel
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.Account.Transaction {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Account.Transaction.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Account.Transaction.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Account.Transaction.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery.TransactionLevel {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery {
    public enum TransactionLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case advertiser = "ADVERTISER"
        case bc = "BC"
    }
}

extension TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var accountIds: [String]?
        public var accountName: String?
        public var billingTypes: [String]?
        public var endTime: String?
        public var ownerOfAccount: [String]?
        public var startTime: String?
        public var transactionTypes: [String]?

        public init(
            accountIds: [String]? = nil,
            accountName: String? = nil,
            billingTypes: [String]? = nil,
            endTime: String? = nil,
            ownerOfAccount: [String]? = nil,
            startTime: String? = nil,
            transactionTypes: [String]? = nil
        ) {
            self.accountIds = accountIds
            self.accountName = accountName
            self.billingTypes = billingTypes
            self.endTime = endTime
            self.ownerOfAccount = ownerOfAccount
            self.startTime = startTime
            self.transactionTypes = transactionTypes
        }
    }
}

extension TikTokBusinessContracts1.Bc.Account.Transaction.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var pageInfo: JSON?
        public var transactionList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(pageInfo: JSON? = nil, transactionList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.pageInfo = pageInfo
            self.transactionList = transactionList
            self.additional = additional
        }
    }
}
