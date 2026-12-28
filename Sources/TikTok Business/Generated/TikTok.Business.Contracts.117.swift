public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.SmartPlus.Ad {
    public struct Status: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.SmartPlus.Ad {
    public var status: TikTok.Business.Path.SmartPlus.Ad.Status { .init(contract: contract) }
}

extension TikTok.Business.Path.SmartPlus.Ad.Status {
    public func update(
        advertiserId: String,
        operationStatus: TikTokBusinessContracts3.SmartPlus.Ad.Status.Request.Update.OperationStatus,
        smartPlusAdIds: [String]
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Status.Reply.Update {
        try await self.contract.smartPlus.ad.status.update(
            TikTokBusinessContracts3.SmartPlus.Ad.Status.Request.Update(advertiserId: advertiserId, operationStatus: operationStatus, smartPlusAdIds: smartPlusAdIds)
        )
    }
}
