public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Campaign {
    public struct Status: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Campaign {
    public var status: TikTok.Business.Path.Campaign.Status { .init(contract: contract) }
}

extension TikTok.Business.Path.Campaign.Status {
    public func update(
        advertiserId: String? = nil,
        campaignIds: [String]? = nil,
        operationStatus: String? = nil,
        postbackWindowMode: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.Status.Reply.Update {
        try await self.contract.campaign.status.update(
            TikTokBusinessContracts1.Campaign.Status.Request.Update(advertiserId: advertiserId, campaignIds: campaignIds, operationStatus: operationStatus, postbackWindowMode: postbackWindowMode)
        )
    }
}
