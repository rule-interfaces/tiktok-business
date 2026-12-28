public import Form_JSON
public import JSON
public import JSON_Decimal
public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.SmartPlus {
    public struct Campaign: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.SmartPlus {
    public var campaign: TikTok.Business.Path.SmartPlus.Campaign { .init(contract: contract) }
}

extension TikTok.Business.Path.SmartPlus.Campaign {
    public func create(
        advertiserId: String,
        campaignName: String,
        objectiveType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.ObjectiveType,
        requestId: String,
        appId: String? = nil,
        appPromotionType: String? = nil,
        bidAlignType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.BidAlignType? = nil,
        budget: JSON.Decimal? = nil,
        budgetMode: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.BudgetMode? = nil,
        budgetOptimizeOn: Bool? = nil,
        campaignAppProfilePageState: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CampaignAppProfilePageState? = nil,
        campaignType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CampaignType? = nil,
        catalogEnabled: Bool? = nil,
        catalogType: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.CatalogType? = nil,
        disableSkanCampaign: Bool? = nil,
        isAdvancedDedicatedCampaign: Bool? = nil,
        isPromotionalCampaign: Bool? = nil,
        openApiPartner: String? = nil,
        operationStatus: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.OperationStatus? = nil,
        poNumber: String? = nil,
        postbackWindowMode: TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.PostbackWindowMode? = nil,
        salesDestination: String? = nil,
        specialIndustries: [TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create.SpecialIndustries]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Create {
        try await self.contract.smartPlus.campaign.create(
            TikTokBusinessContracts3.SmartPlus.Campaign.Request.Create(
                advertiserId: advertiserId,
                campaignName: campaignName,
                objectiveType: objectiveType,
                requestId: requestId,
                appId: appId,
                appPromotionType: appPromotionType,
                bidAlignType: bidAlignType,
                budget: budget,
                budgetMode: budgetMode,
                budgetOptimizeOn: budgetOptimizeOn,
                campaignAppProfilePageState: campaignAppProfilePageState,
                campaignType: campaignType,
                catalogEnabled: catalogEnabled,
                catalogType: catalogType,
                disableSkanCampaign: disableSkanCampaign,
                isAdvancedDedicatedCampaign: isAdvancedDedicatedCampaign,
                isPromotionalCampaign: isPromotionalCampaign,
                openApiPartner: openApiPartner,
                operationStatus: operationStatus,
                poNumber: poNumber,
                postbackWindowMode: postbackWindowMode,
                salesDestination: salesDestination,
                specialIndustries: specialIndustries
            )
        )
    }

    public func get(
        advertiserId: String,
        fields: JSON.Text<[String]>? = nil,
        filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Get {
        try await self.contract.smartPlus.campaign.get(
            TikTokBusinessContracts3.SmartPlus.Campaign.Request.GetQuery(advertiserId: advertiserId, fields: fields, filtering: filtering, page: page, pageSize: pageSize)
        )
    }

    public func update(
        advertiserId: String,
        campaignId: String,
        budget: JSON.Decimal? = nil,
        campaignName: String? = nil,
        poNumber: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Campaign.Reply.Update {
        try await self.contract.smartPlus.campaign.update(
            TikTokBusinessContracts3.SmartPlus.Campaign.Request.Update(advertiserId: advertiserId, campaignId: campaignId, budget: budget, campaignName: campaignName, poNumber: poNumber)
        )
    }
}
