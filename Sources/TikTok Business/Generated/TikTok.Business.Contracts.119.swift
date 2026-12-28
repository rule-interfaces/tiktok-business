public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.SmartPlus.Adgroup {
    public struct Status: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.SmartPlus.Adgroup {
    public var status: TikTok.Business.Path.SmartPlus.Adgroup.Status { .init(contract: contract) }
}

extension TikTok.Business.Path.SmartPlus.Adgroup.Status {
    public func update(
        adgroupIds: [String],
        advertiserId: String,
        operationStatus: TikTokBusinessContracts3.SmartPlus.Adgroup.Status.Request.Update.OperationStatus
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Adgroup.Status.Reply.Update {
        try await self.contract.smartPlus.adgroup.status.update(
            TikTokBusinessContracts3.SmartPlus.Adgroup.Status.Request.Update(adgroupIds: adgroupIds, advertiserId: advertiserId, operationStatus: operationStatus)
        )
    }
}
