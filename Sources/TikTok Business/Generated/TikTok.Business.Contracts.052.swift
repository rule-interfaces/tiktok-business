public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Tool {
    public struct Bid: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool {
    public var bid: TikTok.Business.Path.Tool.Bid { .init(contract: contract) }
}

extension TikTok.Business.Path.Tool.Bid {
    public func recommend(
        advertiserId: String,
        locationIds: [String],
        objectiveType: TikTokBusinessContracts1.Tool.Bid.Request.Recommend.ObjectiveType,
        campaignId: String? = nil,
        externalAction: TikTokBusinessContracts1.Tool.Bid.Request.Recommend.ExternalAction? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Bid.Reply.Recommend {
        try await self.contract.tool.bid.recommend(
            TikTokBusinessContracts1.Tool.Bid.Request.Recommend(
                advertiserId: advertiserId,
                locationIds: locationIds,
                objectiveType: objectiveType,
                campaignId: campaignId,
                externalAction: externalAction
            )
        )
    }
}
