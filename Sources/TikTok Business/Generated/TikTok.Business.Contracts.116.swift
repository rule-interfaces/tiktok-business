public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.SmartPlus.Ad {
    public struct MaterialStatus: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.SmartPlus.Ad {
    public var materialStatus: TikTok.Business.Path.SmartPlus.Ad.MaterialStatus { .init(contract: contract) }
}

extension TikTok.Business.Path.SmartPlus.Ad.MaterialStatus {
    public func update(
        adMaterialIds: [String],
        advertiserId: String,
        operationStatus: TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Request.Update.OperationStatus,
        smartPlusAdId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Reply.Update {
        try await self.contract.smartPlus.ad.materialStatus.update(
            TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Request.Update(
                adMaterialIds: adMaterialIds,
                advertiserId: advertiserId,
                operationStatus: operationStatus,
                smartPlusAdId: smartPlusAdId
            )
        )
    }
}
