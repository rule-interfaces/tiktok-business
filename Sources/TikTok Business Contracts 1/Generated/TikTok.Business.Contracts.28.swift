public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_JSON
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts1.Bc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transaction: Transaction.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Transaction.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Bc.Transaction: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Transaction.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/transaction/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Transaction.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Transaction.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Transaction {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Transaction.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery.Filtering>?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            bcId: String,
            filtering: JSON.Text<TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery.Filtering>? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.bcId = bcId
            self.filtering = filtering
            self.startDate = startDate
            self.endDate = endDate
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.Transaction {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Transaction.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Transaction.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Transaction.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery.Filtering.FundsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FUNDS_TYPE_CASH": .fundsTypeCash
            case "FUNDS_TYPE_GRANT": .fundsTypeGrant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fundsTypeCash: "FUNDS_TYPE_CASH"
        case .fundsTypeGrant: "FUNDS_TYPE_GRANT"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery.Filtering {
    public enum FundsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fundsTypeCash
        case fundsTypeGrant
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var fundsType: [TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery.Filtering.FundsType]?

        public init(fundsType: [TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery.Filtering.FundsType]? = nil) {
            self.fundsType = fundsType
        }
    }
}

extension TikTokBusinessContracts1.Bc.Transaction.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        public var pageInfo: JSON?
        public var transactionSummary: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, pageInfo: JSON? = nil, transactionSummary: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.pageInfo = pageInfo
            self.transactionSummary = transactionSummary
            self.additional = additional
        }
    }
}
