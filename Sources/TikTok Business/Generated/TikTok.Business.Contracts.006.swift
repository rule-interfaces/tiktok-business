public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Ad {
    public struct Status: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Ad {
    public var status: TikTok.Business.Path.Ad.Status { .init(contract: contract) }
}

extension TikTok.Business.Path.Ad.Status {
    public func update(
        advertiserId: String,
        operationStatus: String,
        acoAdIds: [String]? = nil,
        adIds: [String]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Status.Reply.Update {
        try await self.contract.ad.status.update(TikTokBusinessContracts1.Ad.Status.Request.Update(advertiserId: advertiserId, operationStatus: operationStatus, acoAdIds: acoAdIds, adIds: adIds))
    }
}
