public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.App {
    public struct OptimizationEvent: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.App {
    public var optimizationEvent: TikTok.Business.Path.App.OptimizationEvent { .init(contract: contract) }
}

extension TikTok.Business.Path.App.OptimizationEvent {
    public func callAsFunction(
        appId: String,
        advertiserId: String,
        optimizationGoal: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.OptimizationGoal,
        placement: JSON.Text<[TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.Placement]>? = nil,
        placementType: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.PlacementType? = nil,
        objective: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.Objective? = nil,
        availableOnly: Bool? = nil,
        isSkan: Bool? = nil,
        appPromotionType: TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery.AppPromotionType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.OptimizationEvent.Reply.CallAsFunction {
        try await self.contract.app.optimizationEvent(
            TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.CallAsFunctionQuery(
                appId: appId,
                advertiserId: advertiserId,
                optimizationGoal: optimizationGoal,
                placement: placement,
                placementType: placementType,
                objective: objective,
                availableOnly: availableOnly,
                isSkan: isSkan,
                appPromotionType: appPromotionType
            )
        )
    }

    public func retargeting(appId: String, advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.OptimizationEvent.Reply.Retargeting {
        try await self.contract.app.optimizationEvent.retargeting(TikTokBusinessContracts2.App.OptimizationEvent.RequestValues.RetargetingQuery(appId: appId, advertiserId: advertiserId))
    }
}
