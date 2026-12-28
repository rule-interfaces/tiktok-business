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
    public struct Campaign: Campaign.Interface, Sendable {
        public protocol Interface {
            var status: TikTokBusinessContracts1.Campaign.Status { get }
            var gmvMax: TikTokBusinessContracts1.Campaign.GmvMax { get }
            func create(_ request: TikTokBusinessContracts1.Campaign.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.Reply.Create
            func get(_ query: TikTokBusinessContracts1.Campaign.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.Reply.Get
            func update(_ request: TikTokBusinessContracts1.Campaign.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Campaign: HTTP.Interface {}

extension TikTokBusinessContracts1.Campaign.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/campaign/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Campaign.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/campaign/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Campaign.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/campaign/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Campaign.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Campaign.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Campaign.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Campaign {
    public enum Request {}
}

extension TikTokBusinessContracts1.Campaign.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var campaignName: String
        public var objectiveType: String
        public var appId: String?
        public var appPromotionType: String?
        public var bidType: String?
        public var budget: JSON.Decimal?
        public var budgetMode: String?
        public var budgetOptimizeOn: Bool?
        public var campaignAppProfilePageState: String?
        public var campaignProductSource: String?
        public var campaignType: String?
        public var catalogEnabled: Bool?
        public var deepBidType: String?
        public var disableSkanCampaign: Bool?
        public var internalChannel: String?
        public var isAdvancedDedicatedCampaign: Bool?
        public var isSearchCampaign: Bool?
        public var operationStatus: String?
        public var optimizationGoal: String?
        public var pluginPartner: String?
        public var poNumber: String?
        public var postbackWindowMode: String?
        public var requestId: String?
        public var rfCampaignType: String?
        public var roasBid: Double?
        public var rtaBidEnabled: Bool?
        public var rtaId: String?
        public var rtaProductSelectionEnabled: Bool?
        public var salesDestination: String?
        public var specialIndustries: [String]?
        public var virtualObjectiveType: String?

        public init(
            advertiserId: String,
            campaignName: String,
            objectiveType: String,
            appId: String? = nil,
            appPromotionType: String? = nil,
            bidType: String? = nil,
            budget: JSON.Decimal? = nil,
            budgetMode: String? = nil,
            budgetOptimizeOn: Bool? = nil,
            campaignAppProfilePageState: String? = nil,
            campaignProductSource: String? = nil,
            campaignType: String? = nil,
            catalogEnabled: Bool? = nil,
            deepBidType: String? = nil,
            disableSkanCampaign: Bool? = nil,
            internalChannel: String? = nil,
            isAdvancedDedicatedCampaign: Bool? = nil,
            isSearchCampaign: Bool? = nil,
            operationStatus: String? = nil,
            optimizationGoal: String? = nil,
            pluginPartner: String? = nil,
            poNumber: String? = nil,
            postbackWindowMode: String? = nil,
            requestId: String? = nil,
            rfCampaignType: String? = nil,
            roasBid: Double? = nil,
            rtaBidEnabled: Bool? = nil,
            rtaId: String? = nil,
            rtaProductSelectionEnabled: Bool? = nil,
            salesDestination: String? = nil,
            specialIndustries: [String]? = nil,
            virtualObjectiveType: String? = nil
        ) {
            self.advertiserId = advertiserId
            self.campaignName = campaignName
            self.objectiveType = objectiveType
            self.appId = appId
            self.appPromotionType = appPromotionType
            self.bidType = bidType
            self.budget = budget
            self.budgetMode = budgetMode
            self.budgetOptimizeOn = budgetOptimizeOn
            self.campaignAppProfilePageState = campaignAppProfilePageState
            self.campaignProductSource = campaignProductSource
            self.campaignType = campaignType
            self.catalogEnabled = catalogEnabled
            self.deepBidType = deepBidType
            self.disableSkanCampaign = disableSkanCampaign
            self.internalChannel = internalChannel
            self.isAdvancedDedicatedCampaign = isAdvancedDedicatedCampaign
            self.isSearchCampaign = isSearchCampaign
            self.operationStatus = operationStatus
            self.optimizationGoal = optimizationGoal
            self.pluginPartner = pluginPartner
            self.poNumber = poNumber
            self.postbackWindowMode = postbackWindowMode
            self.requestId = requestId
            self.rfCampaignType = rfCampaignType
            self.roasBid = roasBid
            self.rtaBidEnabled = rtaBidEnabled
            self.rtaId = rtaId
            self.rtaProductSelectionEnabled = rtaProductSelectionEnabled
            self.salesDestination = salesDestination
            self.specialIndustries = specialIndustries
            self.virtualObjectiveType = virtualObjectiveType
        }
    }
}

extension TikTokBusinessContracts1.Campaign.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var filtering: JSON.Text<TikTokBusinessContracts1.Campaign.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?
        public var fields: JSON.Text<[String]>?
        public var excludeFieldTypesInResponse: JSON.Text<[String]>?

        public init(
            advertiserId: String,
            filtering: JSON.Text<TikTokBusinessContracts1.Campaign.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            fields: JSON.Text<[String]>? = nil,
            excludeFieldTypesInResponse: JSON.Text<[String]>? = nil
        ) {
            self.advertiserId = advertiserId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
            self.fields = fields
            self.excludeFieldTypesInResponse = excludeFieldTypesInResponse
        }
    }
}

extension TikTokBusinessContracts1.Campaign.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var campaignId: String
        public var budget: JSON.Decimal?
        public var campaignName: String?
        public var poNumber: String?
        public var specialIndustries: [String]?

        public init(advertiserId: String, campaignId: String, budget: JSON.Decimal? = nil, campaignName: String? = nil, poNumber: String? = nil, specialIndustries: [String]? = nil) {
            self.advertiserId = advertiserId
            self.campaignId = campaignId
            self.budget = budget
            self.campaignName = campaignName
            self.poNumber = poNumber
            self.specialIndustries = specialIndustries
        }
    }
}

extension TikTokBusinessContracts1.Campaign {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Campaign.Reply {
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

extension TikTokBusinessContracts1.Campaign.Reply {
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

extension TikTokBusinessContracts1.Campaign.Reply {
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

extension TikTokBusinessContracts1.Campaign.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var buyingTypes: [String]?
        public var campaignIds: [String]?
        public var campaignName: String?
        public var campaignProductSource: String?
        public var campaignSystemOrigins: [String]?
        public var campaignType: String?
        public var creationFilterEndTime: String?
        public var creationFilterStartTime: String?
        public var creativeCampaignType: [String]?
        public var isSmartPerformanceCampaign: Bool?
        public var objectiveType: String?
        public var optimizationGoal: String?
        public var primaryStatus: String?
        public var salesDestination: String?
        public var secondaryStatus: String?
        public var splitTestEnabled: Bool?

        public init(
            buyingTypes: [String]? = nil,
            campaignIds: [String]? = nil,
            campaignName: String? = nil,
            campaignProductSource: String? = nil,
            campaignSystemOrigins: [String]? = nil,
            campaignType: String? = nil,
            creationFilterEndTime: String? = nil,
            creationFilterStartTime: String? = nil,
            creativeCampaignType: [String]? = nil,
            isSmartPerformanceCampaign: Bool? = nil,
            objectiveType: String? = nil,
            optimizationGoal: String? = nil,
            primaryStatus: String? = nil,
            salesDestination: String? = nil,
            secondaryStatus: String? = nil,
            splitTestEnabled: Bool? = nil
        ) {
            self.buyingTypes = buyingTypes
            self.campaignIds = campaignIds
            self.campaignName = campaignName
            self.campaignProductSource = campaignProductSource
            self.campaignSystemOrigins = campaignSystemOrigins
            self.campaignType = campaignType
            self.creationFilterEndTime = creationFilterEndTime
            self.creationFilterStartTime = creationFilterStartTime
            self.creativeCampaignType = creativeCampaignType
            self.isSmartPerformanceCampaign = isSmartPerformanceCampaign
            self.objectiveType = objectiveType
            self.optimizationGoal = optimizationGoal
            self.primaryStatus = primaryStatus
            self.salesDestination = salesDestination
            self.secondaryStatus = secondaryStatus
            self.splitTestEnabled = splitTestEnabled
        }
    }
}
