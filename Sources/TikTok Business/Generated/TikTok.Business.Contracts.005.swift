public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Ad.Aco {
    public struct MaterialStatus: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Ad.Aco {
    public var materialStatus: TikTok.Business.Path.Ad.Aco.MaterialStatus { .init(contract: contract) }
}

extension TikTok.Business.Path.Ad.Aco.MaterialStatus {
    public func update(
        adGroupId: String,
        advertiserId: String,
        materialIds: [String],
        materialStatus: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Reply.Update {
        try await self.contract.ad.aco.materialStatus.update(
            TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Request.Update(adGroupId: adGroupId, advertiserId: advertiserId, materialIds: materialIds, materialStatus: materialStatus)
        )
    }
}
