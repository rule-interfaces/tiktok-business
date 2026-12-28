public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.SmartPlus.Campaign {
    public struct Status: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.SmartPlus.Campaign {
    public var status: TikTok.Business.Path.SmartPlus.Campaign.Status { .init(contract: contract) }
}

extension TikTok.Business.Path.SmartPlus.Campaign.Status {
    public func update(
        advertiserId: String,
        campaignIds: [String],
        operationStatus: TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update.OperationStatus,
        postbackWindowMode: TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update.PostbackWindowMode? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Campaign.Status.Reply.Update {
        try await self.contract.smartPlus.campaign.status.update(
            TikTokBusinessContracts3.SmartPlus.Campaign.Status.Request.Update(
                advertiserId: advertiserId,
                campaignIds: campaignIds,
                operationStatus: operationStatus,
                postbackWindowMode: postbackWindowMode
            )
        )
    }
}
