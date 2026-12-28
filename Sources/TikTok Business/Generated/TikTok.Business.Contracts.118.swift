public import Form_JSON
public import JSON
public import JSON_Decimal
public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.SmartPlus {
    public struct Adgroup: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.SmartPlus {
    public var adgroup: TikTok.Business.Path.SmartPlus.Adgroup { .init(contract: contract) }
}

extension TikTok.Business.Path.SmartPlus.Adgroup {
    public func create(
        adgroupName: String,
        advertiserId: String,
        billingEvent: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BillingEvent,
        campaignId: String,
        optimizationGoal: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OptimizationGoal,
        promotionType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionType,
        requestId: String,
        scheduleStartTime: String,
        scheduleType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ScheduleType,
        targetingSpec: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingSpec,
        appId: String? = nil,
        attributionEventCount: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.AttributionEventCount? = nil,
        bidPrice: JSON.Decimal? = nil,
        bidType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BidType? = nil,
        budget: JSON.Decimal? = nil,
        budgetMode: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.BudgetMode? = nil,
        catalogAuthorizedBcId: String? = nil,
        catalogId: String? = nil,
        clickAttributionWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ClickAttributionWindow? = nil,
        commentDisabled: Bool? = nil,
        conversionBidPrice: JSON.Decimal? = nil,
        customConversionId: String? = nil,
        dayparting: String? = nil,
        deepBidType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepBidType? = nil,
        deepCpabid: JSON.Decimal? = nil,
        deepFunnelEventSource: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelEventSource? = nil,
        deepFunnelEventSourceId: String? = nil,
        deepFunnelOptimizationEvent: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelOptimizationEvent? = nil,
        deepFunnelOptimizationStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.DeepFunnelOptimizationStatus? = nil,
        engagedViewAttributionWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.EngagedViewAttributionWindow? = nil,
        identityAuthorizedBcId: String? = nil,
        identityId: String? = nil,
        identityType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.IdentityType? = nil,
        messageEventSetId: String? = nil,
        messagingAppAccountId: String? = nil,
        messagingAppType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.MessagingAppType? = nil,
        minBudget: JSON.Decimal? = nil,
        moviePremiereDate: String? = nil,
        openApiPartner: String? = nil,
        operationStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OperationStatus? = nil,
        optimizationEvent: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.OptimizationEvent? = nil,
        phoneInfo: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PhoneInfo? = nil,
        pixelId: String? = nil,
        placementType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PlacementType? = nil,
        placements: [TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.Placements]? = nil,
        productSource: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ProductSource? = nil,
        promotionTargetType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionTargetType? = nil,
        promotionWebsiteType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.PromotionWebsiteType? = nil,
        roasBid: Double? = nil,
        scheduleEndTime: String? = nil,
        shareDisabled: Bool? = nil,
        suggestionAudienceEnabled: Bool? = nil,
        targetingOptimizationMode: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.TargetingOptimizationMode? = nil,
        vboWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.VboWindow? = nil,
        videoDownloadDisabled: Bool? = nil,
        viewAttributionWindow: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ViewAttributionWindow? = nil,
        zaloIdType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create.ZaloIdType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Create {
        try await self.contract.smartPlus.adgroup.create(
            TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Create(
                adgroupName: adgroupName,
                advertiserId: advertiserId,
                billingEvent: billingEvent,
                campaignId: campaignId,
                optimizationGoal: optimizationGoal,
                promotionType: promotionType,
                requestId: requestId,
                scheduleStartTime: scheduleStartTime,
                scheduleType: scheduleType,
                targetingSpec: targetingSpec,
                appId: appId,
                attributionEventCount: attributionEventCount,
                bidPrice: bidPrice,
                bidType: bidType,
                budget: budget,
                budgetMode: budgetMode,
                catalogAuthorizedBcId: catalogAuthorizedBcId,
                catalogId: catalogId,
                clickAttributionWindow: clickAttributionWindow,
                commentDisabled: commentDisabled,
                conversionBidPrice: conversionBidPrice,
                customConversionId: customConversionId,
                dayparting: dayparting,
                deepBidType: deepBidType,
                deepCpabid: deepCpabid,
                deepFunnelEventSource: deepFunnelEventSource,
                deepFunnelEventSourceId: deepFunnelEventSourceId,
                deepFunnelOptimizationEvent: deepFunnelOptimizationEvent,
                deepFunnelOptimizationStatus: deepFunnelOptimizationStatus,
                engagedViewAttributionWindow: engagedViewAttributionWindow,
                identityAuthorizedBcId: identityAuthorizedBcId,
                identityId: identityId,
                identityType: identityType,
                messageEventSetId: messageEventSetId,
                messagingAppAccountId: messagingAppAccountId,
                messagingAppType: messagingAppType,
                minBudget: minBudget,
                moviePremiereDate: moviePremiereDate,
                openApiPartner: openApiPartner,
                operationStatus: operationStatus,
                optimizationEvent: optimizationEvent,
                phoneInfo: phoneInfo,
                pixelId: pixelId,
                placementType: placementType,
                placements: placements,
                productSource: productSource,
                promotionTargetType: promotionTargetType,
                promotionWebsiteType: promotionWebsiteType,
                roasBid: roasBid,
                scheduleEndTime: scheduleEndTime,
                shareDisabled: shareDisabled,
                suggestionAudienceEnabled: suggestionAudienceEnabled,
                targetingOptimizationMode: targetingOptimizationMode,
                vboWindow: vboWindow,
                videoDownloadDisabled: videoDownloadDisabled,
                viewAttributionWindow: viewAttributionWindow,
                zaloIdType: zaloIdType
            )
        )
    }

    public func get(
        advertiserId: String,
        filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        fields: JSON.Text<[String]>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Get {
        try await self.contract.smartPlus.adgroup.get(
            TikTokBusinessContracts3.SmartPlus.Adgroup.Request.GetQuery(advertiserId: advertiserId, filtering: filtering, page: page, pageSize: pageSize, fields: fields)
        )
    }

    public func update(
        adgroupId: String,
        advertiserId: String,
        adgroupName: String? = nil,
        bidPrice: JSON.Decimal? = nil,
        budget: JSON.Decimal? = nil,
        commentDisabled: Bool? = nil,
        conversionBidPrice: JSON.Decimal? = nil,
        dayparting: String? = nil,
        minBudget: JSON.Decimal? = nil,
        pacing: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.Pacing? = nil,
        roasBid: Double? = nil,
        scheduleEndTime: String? = nil,
        scheduleStartTime: String? = nil,
        scheduleType: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.ScheduleType? = nil,
        shareDisabled: Bool? = nil,
        suggestionAudienceEnabled: Bool? = nil,
        targetingOptimizationMode: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingOptimizationMode? = nil,
        targetingSpec: TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update.TargetingSpec? = nil,
        moviePremiereDate: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Adgroup.Reply.Update {
        try await self.contract.smartPlus.adgroup.update(
            TikTokBusinessContracts3.SmartPlus.Adgroup.Request.Update(
                adgroupId: adgroupId,
                advertiserId: advertiserId,
                adgroupName: adgroupName,
                bidPrice: bidPrice,
                budget: budget,
                commentDisabled: commentDisabled,
                conversionBidPrice: conversionBidPrice,
                dayparting: dayparting,
                minBudget: minBudget,
                pacing: pacing,
                roasBid: roasBid,
                scheduleEndTime: scheduleEndTime,
                scheduleStartTime: scheduleStartTime,
                scheduleType: scheduleType,
                shareDisabled: shareDisabled,
                suggestionAudienceEnabled: suggestionAudienceEnabled,
                targetingOptimizationMode: targetingOptimizationMode,
                targetingSpec: targetingSpec,
                moviePremiereDate: moviePremiereDate
            )
        )
    }
}
