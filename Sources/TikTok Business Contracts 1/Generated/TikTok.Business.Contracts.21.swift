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

extension TikTokBusinessContracts1.Bc.Invoice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unpaid: Unpaid.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TikTokBusinessContracts1.Bc.Invoice.Unpaid.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Invoice.Unpaid.Reply.Get
        }
    }
}

extension TikTokBusinessContracts1.Bc.Invoice.Unpaid: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Invoice.Unpaid.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/invoice/unpaid/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.Invoice.Unpaid.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Invoice.Unpaid.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Invoice.Unpaid.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Invoice.Unpaid {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Invoice.Unpaid.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public let invoiceType: TikTokBusinessContracts1.Bc.Invoice.Unpaid.Request.GetQuery.InvoiceType

        public init(bcId: String) {
            self.bcId = bcId
            self.invoiceType = .recon
        }

        private init(bcId: String, invoiceType: TikTokBusinessContracts1.Bc.Invoice.Unpaid.Request.GetQuery.InvoiceType) {
            self.bcId = bcId
            self.invoiceType = invoiceType
        }
    }
}

extension TikTokBusinessContracts1.Bc.Invoice.Unpaid {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Invoice.Unpaid.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.Invoice.Unpaid.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.Invoice.Unpaid.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.Invoice.Unpaid.Request.GetQuery.InvoiceType {
    public var description: String { rawValue }
}

extension TikTokBusinessContracts1.Bc.Invoice.Unpaid.Request.GetQuery {
    public enum InvoiceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recon = "RECON"
    }
}

extension TikTokBusinessContracts1.Bc.Invoice.Unpaid.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var result: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(result: JSON? = nil, additional: [String: JSON] = [:]) {
            self.result = result
            self.additional = additional
        }
    }
}
