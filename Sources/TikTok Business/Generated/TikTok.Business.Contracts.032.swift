public import Form_JSON
public import JSON
public import JSON_Decimal
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Campaign: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var campaign: TikTok.Business.Path.Campaign { .init(contract: contract) }
}

extension TikTok.Business.Path.Campaign {
    public func create(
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
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.Reply.Create {
        try await self.contract.campaign.create(
            TikTokBusinessContracts1.Campaign.Request.Create(
                advertiserId: advertiserId,
                campaignName: campaignName,
                objectiveType: objectiveType,
                appId: appId,
                appPromotionType: appPromotionType,
                bidType: bidType,
                budget: budget,
                budgetMode: budgetMode,
                budgetOptimizeOn: budgetOptimizeOn,
                campaignAppProfilePageState: campaignAppProfilePageState,
                campaignProductSource: campaignProductSource,
                campaignType: campaignType,
                catalogEnabled: catalogEnabled,
                deepBidType: deepBidType,
                disableSkanCampaign: disableSkanCampaign,
                internalChannel: internalChannel,
                isAdvancedDedicatedCampaign: isAdvancedDedicatedCampaign,
                isSearchCampaign: isSearchCampaign,
                operationStatus: operationStatus,
                optimizationGoal: optimizationGoal,
                pluginPartner: pluginPartner,
                poNumber: poNumber,
                postbackWindowMode: postbackWindowMode,
                requestId: requestId,
                rfCampaignType: rfCampaignType,
                roasBid: roasBid,
                rtaBidEnabled: rtaBidEnabled,
                rtaId: rtaId,
                rtaProductSelectionEnabled: rtaProductSelectionEnabled,
                salesDestination: salesDestination,
                specialIndustries: specialIndustries,
                virtualObjectiveType: virtualObjectiveType
            )
        )
    }

    public func get(
        advertiserId: String,
        filtering: JSON.Text<TikTokBusinessContracts1.Campaign.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        fields: JSON.Text<[String]>? = nil,
        excludeFieldTypesInResponse: JSON.Text<[String]>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.Reply.Get {
        try await self.contract.campaign.get(
            TikTokBusinessContracts1.Campaign.Request.GetQuery(
                advertiserId: advertiserId,
                filtering: filtering,
                page: page,
                pageSize: pageSize,
                fields: fields,
                excludeFieldTypesInResponse: excludeFieldTypesInResponse
            )
        )
    }

    public func update(
        advertiserId: String,
        campaignId: String,
        budget: JSON.Decimal? = nil,
        campaignName: String? = nil,
        poNumber: String? = nil,
        specialIndustries: [String]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.Reply.Update {
        try await self.contract.campaign.update(
            TikTokBusinessContracts1.Campaign.Request.Update(
                advertiserId: advertiserId,
                campaignId: campaignId,
                budget: budget,
                campaignName: campaignName,
                poNumber: poNumber,
                specialIndustries: specialIndustries
            )
        )
    }
}
