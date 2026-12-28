public import Form
import Form_Decimal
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
public import JSON_Decimal
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Advertiser: Advertiser.Interface, Sendable {
        public protocol Interface {
            var balance: TikTokBusinessContracts1.Advertiser.Balance { get }
            var transaction: TikTokBusinessContracts1.Advertiser.Transaction { get }
            func info(_ query: TikTokBusinessContracts1.Advertiser.Request.InfoQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Advertiser.Reply.Info
            func update(_ request: TikTokBusinessContracts1.Advertiser.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Advertiser.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Advertiser: HTTP.Interface {}

extension TikTokBusinessContracts1.Advertiser.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/advertiser/info"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Advertiser.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Advertiser.Reply.Info.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Advertiser.Reply.Info.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Advertiser.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/advertiser/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Advertiser.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Advertiser.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Advertiser.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Advertiser {
    public enum Request {}
}

extension TikTokBusinessContracts1.Advertiser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var advertiserIds: JSON.Text<[String]>
        public var fields: JSON.Text<[String]>?

        public init(advertiserIds: JSON.Text<[String]>, fields: JSON.Text<[String]>? = nil) {
            self.advertiserIds = advertiserIds
            self.fields = fields
        }
    }
}

extension TikTokBusinessContracts1.Advertiser.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var advertiserBudgets: [TikTokBusinessContracts1.Advertiser.Request.Update.AdvertiserBudgets]?
        public var advertiserId: String?
        public var advertiserName: String?
        public var bcId: Int64?
        public var budgetUpdateType: String?
        public var childBcId: Int64?
        public var company: String?
        public var contactEmail: String?
        public var contactName: String?
        public var contactNumber: String?
        public var licenseImageId: String?
        public var licenseNo: String?
        public var needSubmitCertificate: Bool?
        public var promotionLink: String?
        public var qualificationImages: [TikTokBusinessContracts1.Advertiser.Request.Update.QualificationImages]?
        public var taxMap: [String: String]?

        public init(
            address: String? = nil,
            advertiserBudgets: [TikTokBusinessContracts1.Advertiser.Request.Update.AdvertiserBudgets]? = nil,
            advertiserId: String? = nil,
            advertiserName: String? = nil,
            bcId: Int64? = nil,
            budgetUpdateType: String? = nil,
            childBcId: Int64? = nil,
            company: String? = nil,
            contactEmail: String? = nil,
            contactName: String? = nil,
            contactNumber: String? = nil,
            licenseImageId: String? = nil,
            licenseNo: String? = nil,
            needSubmitCertificate: Bool? = nil,
            promotionLink: String? = nil,
            qualificationImages: [TikTokBusinessContracts1.Advertiser.Request.Update.QualificationImages]? = nil,
            taxMap: [String: String]? = nil
        ) {
            self.address = address
            self.advertiserBudgets = advertiserBudgets
            self.advertiserId = advertiserId
            self.advertiserName = advertiserName
            self.bcId = bcId
            self.budgetUpdateType = budgetUpdateType
            self.childBcId = childBcId
            self.company = company
            self.contactEmail = contactEmail
            self.contactName = contactName
            self.contactNumber = contactNumber
            self.licenseImageId = licenseImageId
            self.licenseNo = licenseNo
            self.needSubmitCertificate = needSubmitCertificate
            self.promotionLink = promotionLink
            self.qualificationImages = qualificationImages
            self.taxMap = taxMap
        }
    }
}

extension TikTokBusinessContracts1.Advertiser {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Advertiser.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Advertiser.Reply.Info.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Advertiser.Reply.Info.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Advertiser.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts1.Advertiser.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts1.Advertiser.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Advertiser.Reply.Info {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts1.Advertiser.Request.Update.AdvertiserBudgets.BudgetMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM_BUDGET": .customBudget
            case "DAILY_BUDGET": .dailyBudget
            case "MONTHLY_BUDGET": .monthlyBudget
            case "UNLIMITED": .unlimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customBudget: "CUSTOM_BUDGET"
        case .dailyBudget: "DAILY_BUDGET"
        case .monthlyBudget: "MONTHLY_BUDGET"
        case .unlimited: "UNLIMITED"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Advertiser.Request.Update.AdvertiserBudgets {
    public enum BudgetMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customBudget
        case dailyBudget
        case monthlyBudget
        case unlimited
        case other(String)
    }
}

extension TikTokBusinessContracts1.Advertiser.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvertiserBudgets: Hashable, Sendable, JSON.Coded {
        public var advertiserId: Int64?
        public var budget: JSON.Decimal?
        public var budgetMode: TikTokBusinessContracts1.Advertiser.Request.Update.AdvertiserBudgets.BudgetMode?

        public init(advertiserId: Int64? = nil, budget: JSON.Decimal? = nil, budgetMode: TikTokBusinessContracts1.Advertiser.Request.Update.AdvertiserBudgets.BudgetMode? = nil) {
            self.advertiserId = advertiserId
            self.budget = budget
            self.budgetMode = budgetMode
        }
    }
}

extension TikTokBusinessContracts1.Advertiser.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QualificationImages: Hashable, Sendable, JSON.Coded {
        public var imageId: String?

        public init(imageId: String? = nil) {
            self.imageId = imageId
        }
    }
}

extension TikTokBusinessContracts1.Advertiser.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var advertiserList: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(advertiserList: JSON? = nil, additional: [String: JSON] = [:]) {
            self.advertiserList = advertiserList
            self.additional = additional
        }
    }
}
