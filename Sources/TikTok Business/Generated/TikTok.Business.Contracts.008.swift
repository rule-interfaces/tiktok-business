public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Adgroup {
    public struct Status: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Adgroup {
    public var status: TikTok.Business.Path.Adgroup.Status { .init(contract: contract) }
}

extension TikTok.Business.Path.Adgroup.Status {
    public func update(
        adgroupIds: [String],
        advertiserId: String,
        operationStatus: String,
        allowPartialSuccess: Bool? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Adgroup.Status.Reply.Update {
        try await self.contract.adgroup.status.update(
            TikTokBusinessContracts1.Adgroup.Status.Request.Update(adgroupIds: adgroupIds, advertiserId: advertiserId, operationStatus: operationStatus, allowPartialSuccess: allowPartialSuccess)
        )
    }
}
