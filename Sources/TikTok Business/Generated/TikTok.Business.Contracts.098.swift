public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.GmvMax {
    public struct Identity: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.GmvMax {
    public var identity: TikTok.Business.Path.GmvMax.Identity { .init(contract: contract) }
}

extension TikTok.Business.Path.GmvMax.Identity {
    public func get(advertiserId: String, storeId: String, storeAuthorizedBcId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Identity.Reply.Get {
        try await self.contract.gmvMax.identity.get(TikTokBusinessContracts2.GmvMax.Identity.Request.GetQuery(advertiserId: advertiserId, storeId: storeId, storeAuthorizedBcId: storeAuthorizedBcId))
    }
}
