public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Tool {
    public struct TargetingCategory: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool {
    public var targetingCategory: TikTok.Business.Path.Tool.TargetingCategory { .init(contract: contract) }
}

extension TikTok.Business.Path.Tool.TargetingCategory {
    public func recommend(
        advertiserId: String,
        appId: String? = nil,
        regionCodes: [String]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.TargetingCategory.Reply.Recommend {
        try await self.contract.tool.targetingCategory.recommend(TikTokBusinessContracts1.Tool.TargetingCategory.Request.Recommend(advertiserId: advertiserId, appId: appId, regionCodes: regionCodes))
    }
}
