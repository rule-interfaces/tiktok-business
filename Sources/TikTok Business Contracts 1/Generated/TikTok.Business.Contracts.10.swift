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

extension TikTokBusinessContracts1.Bc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Advertiser: Advertiser.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TikTokBusinessContracts1.Bc.Advertiser.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Advertiser.Reply.Create
        }
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser: HTTP.Interface {}

extension TikTokBusinessContracts1.Bc.Advertiser.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/bc/advertiser/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Bc.Advertiser.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Bc.Advertiser.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Bc.Advertiser.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser {
    public enum Request {}
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.AdvertiserInfo
        public var bcId: String
        public var customerInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.CustomerInfo
        public var billingGroupInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo?
        public var billingInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingInfo?
        public var contactInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.ContactInfo?
        public var qualificationInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.QualificationInfo?
        public var tiedToBillingGroup: Bool?

        public init(
            advertiserInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.AdvertiserInfo,
            bcId: String,
            customerInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.CustomerInfo,
            billingGroupInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo? = nil,
            billingInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingInfo? = nil,
            contactInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.ContactInfo? = nil,
            qualificationInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.QualificationInfo? = nil,
            tiedToBillingGroup: Bool? = nil
        ) {
            self.advertiserInfo = advertiserInfo
            self.bcId = bcId
            self.customerInfo = customerInfo
            self.billingGroupInfo = billingGroupInfo
            self.billingInfo = billingInfo
            self.contactInfo = contactInfo
            self.qualificationInfo = qualificationInfo
            self.tiedToBillingGroup = tiedToBillingGroup
        }
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Bc.Advertiser.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create.AdvertiserInfo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESERVATION": .reservation
            case "AUCTION": .auction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reservation: "RESERVATION"
        case .auction: "AUCTION"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create.AdvertiserInfo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reservation
        case auction
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo.InvoiceGroupBy {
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

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo.InvoicePayer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AGENCY": .agency
            case "ADVERTISER": .advertiser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agency: "AGENCY"
        case .advertiser: "ADVERTISER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo {
    public enum InvoiceGroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case advertiser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo {
    public enum InvoicePayer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agency
        case advertiser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertiserInfo: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var name: String?
        public var timezone: String?
        public var type: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.AdvertiserInfo.TypeValue?

        public init(currency: String? = nil, name: String? = nil, timezone: String? = nil, type: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.AdvertiserInfo.TypeValue? = nil) {
            self.currency = currency
            self.name = name
            self.timezone = timezone
            self.type = type
        }
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingGroupInfo: Hashable, Sendable, JSON.Coded {
        public var billingGroupId: String?
        public var invoiceGroupBy: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo.InvoiceGroupBy?
        public var invoicePayer: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo.InvoicePayer?

        public init(
            billingGroupId: String? = nil,
            invoiceGroupBy: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo.InvoiceGroupBy? = nil,
            invoicePayer: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo.InvoicePayer? = nil
        ) {
            self.billingGroupId = billingGroupId
            self.invoiceGroupBy = invoiceGroupBy
            self.invoicePayer = invoicePayer
        }
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingInfo: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var taxMap: String?

        public init(address: String? = nil, taxMap: String? = nil) {
            self.address = address
            self.taxMap = taxMap
        }
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactInfo: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?
        public var number: String?

        public init(email: String? = nil, name: String? = nil, number: String? = nil) {
            self.email = email
            self.name = name
            self.number = number
        }
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerInfo: Hashable, Sendable, JSON.Coded {
        public var company: String?
        public var industry: Int64?
        public var registeredArea: String?

        public init(company: String? = nil, industry: Int64? = nil, registeredArea: String? = nil) {
            self.company = company
            self.industry = industry
            self.registeredArea = registeredArea
        }
    }
}

extension TikTokBusinessContracts1.Bc.Advertiser.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QualificationInfo: Hashable, Sendable, JSON.Coded {
        public var licenseImageId: String?
        public var licenseNo: String?
        public var promotionLink: String?
        public var qualificationImageIds: [String]?

        public init(licenseImageId: String? = nil, licenseNo: String? = nil, promotionLink: String? = nil, qualificationImageIds: [String]? = nil) {
            self.licenseImageId = licenseImageId
            self.licenseNo = licenseNo
            self.promotionLink = promotionLink
            self.qualificationImageIds = qualificationImageIds
        }
    }
}
