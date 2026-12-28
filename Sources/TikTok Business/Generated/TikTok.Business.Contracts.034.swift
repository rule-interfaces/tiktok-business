public import JSON
public import JSON_Decimal
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Campaign {
    public struct GmvMax: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Campaign {
    public var gmvMax: TikTok.Business.Path.Campaign.GmvMax { .init(contract: contract) }
}

extension TikTok.Business.Path.Campaign.GmvMax {
    public func create(
        advertiserId: String,
        campaignName: String,
        requestId: String,
        scheduleStartTime: String,
        scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ScheduleType,
        shoppingAdsType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ShoppingAdsType,
        storeAuthorizedBcId: String,
        storeId: String,
        affiliatePostsEnabled: Bool? = nil,
        autoBudgetEnabled: Bool? = nil,
        budget: JSON.Decimal? = nil,
        customAnchorVideoList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.CustomAnchorVideoList]? = nil,
        identityList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.IdentityList]? = nil,
        itemGroupIds: [String]? = nil,
        itemList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ItemList]? = nil,
        productSpecificType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ProductSpecificType? = nil,
        productVideoSpecificType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.ProductVideoSpecificType? = nil,
        promotionDays: TikTokBusinessContracts1.Campaign.GmvMax.Request.Create.PromotionDays? = nil,
        roasBid: Double? = nil,
        scheduleEndTime: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Reply.Create {
        try await self.contract.campaign.gmvMax.create(
            TikTokBusinessContracts1.Campaign.GmvMax.Request.Create(
                advertiserId: advertiserId,
                campaignName: campaignName,
                requestId: requestId,
                scheduleStartTime: scheduleStartTime,
                scheduleType: scheduleType,
                shoppingAdsType: shoppingAdsType,
                storeAuthorizedBcId: storeAuthorizedBcId,
                storeId: storeId,
                affiliatePostsEnabled: affiliatePostsEnabled,
                autoBudgetEnabled: autoBudgetEnabled,
                budget: budget,
                customAnchorVideoList: customAnchorVideoList,
                identityList: identityList,
                itemGroupIds: itemGroupIds,
                itemList: itemList,
                productSpecificType: productSpecificType,
                productVideoSpecificType: productVideoSpecificType,
                promotionDays: promotionDays,
                roasBid: roasBid,
                scheduleEndTime: scheduleEndTime
            )
        )
    }

    public func info(advertiserId: String, campaignId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Reply.Info {
        try await self.contract.campaign.gmvMax.info(TikTokBusinessContracts1.Campaign.GmvMax.Request.InfoQuery(advertiserId: advertiserId, campaignId: campaignId))
    }

    public func update(
        advertiserId: String,
        campaignId: String,
        affiliatePostsEnabled: Bool? = nil,
        autoBudgetEnabled: Bool? = nil,
        budget: JSON.Decimal? = nil,
        campaignName: String? = nil,
        customAnchorVideoList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.CustomAnchorVideoList]? = nil,
        itemGroupIds: [String]? = nil,
        itemList: [TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ItemList]? = nil,
        promotionDays: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.PromotionDays? = nil,
        roasBid: Double? = nil,
        scheduleEndTime: String? = nil,
        scheduleType: TikTokBusinessContracts1.Campaign.GmvMax.Request.Update.ScheduleType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Reply.Update {
        try await self.contract.campaign.gmvMax.update(
            TikTokBusinessContracts1.Campaign.GmvMax.Request.Update(
                advertiserId: advertiserId,
                campaignId: campaignId,
                affiliatePostsEnabled: affiliatePostsEnabled,
                autoBudgetEnabled: autoBudgetEnabled,
                budget: budget,
                campaignName: campaignName,
                customAnchorVideoList: customAnchorVideoList,
                itemGroupIds: itemGroupIds,
                itemList: itemList,
                promotionDays: promotionDays,
                roasBid: roasBid,
                scheduleEndTime: scheduleEndTime,
                scheduleType: scheduleType
            )
        )
    }
}
