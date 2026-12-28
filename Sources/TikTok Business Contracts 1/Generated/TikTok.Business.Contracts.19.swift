public import Coder
public import Email
import Email_Form
import Email_JSON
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

extension TikTokBusinessContracts1.Bc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingGroup: BillingGroup.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TikTokBusinessContracts1.Bc.BillingGroup.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.BillingGroup.Reply.Create
            func get(_ query: TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.BillingGroup.Reply.Get
            func update(_ request: TikTokBusinessContracts1.Bc.BillingGroup.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.BillingGroup.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.BillingGroup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/billing_group/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.BillingGroup.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.BillingGroup.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.BillingGroup.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/bc/billing_group/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.BillingGroup.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.BillingGroup.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/billing_group/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.BillingGroup.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.BillingGroup.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.BillingGroup.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserIds: [String]
        public var bcId: String
        public var billingGroupName: String
        public var billingGroupEmails: [String]?
        public var billingGroupType: TikTokBusinessContracts1.Bc.BillingGroup.Request.Create.BillingGroupType?
        public var isPrimary: Bool?

        public init(
            advertiserIds: [String],
            bcId: String,
            billingGroupName: String,
            billingGroupEmails: [String]? = nil,
            billingGroupType: TikTokBusinessContracts1.Bc.BillingGroup.Request.Create.BillingGroupType? = nil,
            isPrimary: Bool? = nil
        ) {
            self.advertiserIds = advertiserIds
            self.bcId = bcId
            self.billingGroupName = billingGroupName
            self.billingGroupEmails = billingGroupEmails
            self.billingGroupType = billingGroupType
            self.isPrimary = isPrimary
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var filtering: JSON.Text<TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(bcId: String, filtering: JSON.Text<TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering>? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.bcId = bcId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var billingGroupId: String
        public var addAdvertiserIds: [String]?
        public var deleteAdvertiserIds: [String]?
        public var isPrimary: Bool?
        public var newBillingGroupEmails: [Coder::Coder.Text<Email::Email.Address>]?
        public var newBillingGroupName: String?

        public init(
            bcId: String,
            billingGroupId: String,
            addAdvertiserIds: [String]? = nil,
            deleteAdvertiserIds: [String]? = nil,
            isPrimary: Bool? = nil,
            newBillingGroupEmails: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            newBillingGroupName: String? = nil
        ) {
            self.bcId = bcId
            self.billingGroupId = billingGroupId
            self.addAdvertiserIds = addAdvertiserIds
            self.deleteAdvertiserIds = deleteAdvertiserIds
            self.isPrimary = isPrimary
            self.newBillingGroupEmails = newBillingGroupEmails
            self.newBillingGroupName = newBillingGroupName
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.BillingGroup.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.BillingGroup.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Bc.BillingGroup.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Bc.BillingGroup.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Bc.BillingGroup.Request.Create.BillingGroupType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUCTION": .auction
            case "RESERVATION": .reservation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auction: "AUCTION"
        case .reservation: "RESERVATION"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request.Create {
    public enum BillingGroupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auction
        case reservation
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var billingGroupId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(billingGroupId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.billingGroupId = billingGroupId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering.BilledToType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT": .account
            case "ADVERTISER": .advertiser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "ACCOUNT"
        case .advertiser: "ADVERTISER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering.BillingGroupType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUCTION": .auction
            case "RESERVATION": .reservation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auction: "AUCTION"
        case .reservation: "RESERVATION"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering.InvoiceGroupBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT": .account
            case "ADVERTISER": .advertiser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "ACCOUNT"
        case .advertiser: "ADVERTISER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering {
    public enum BilledToType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case advertiser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering {
    public enum BillingGroupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auction
        case reservation
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering {
    public enum InvoiceGroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case advertiser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var billedToType: TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering.BilledToType?
        public var billingGroupId: String?
        public var billingGroupName: String?
        public var billingGroupType: TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering.BillingGroupType?
        public var invoiceGroupBy: TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering.InvoiceGroupBy?
        public var status: Int64?

        public init(
            billedToType: TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering.BilledToType? = nil,
            billingGroupId: String? = nil,
            billingGroupName: String? = nil,
            billingGroupType: TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering.BillingGroupType? = nil,
            invoiceGroupBy: TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering.InvoiceGroupBy? = nil,
            status: Int64? = nil
        ) {
            self.billedToType = billedToType
            self.billingGroupId = billingGroupId
            self.billingGroupName = billingGroupName
            self.billingGroupType = billingGroupType
            self.invoiceGroupBy = invoiceGroupBy
            self.status = status
        }
    }
}

extension TikTokBusinessContracts1.Bc.BillingGroup.Reply.Get {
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
