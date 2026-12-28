public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.GmvMax {
    public struct ExclusiveAuthorization: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.GmvMax {
    public var exclusiveAuthorization: TikTok.Business.Path.GmvMax.ExclusiveAuthorization { .init(contract: contract) }
}

extension TikTok.Business.Path.GmvMax.ExclusiveAuthorization {
    public func create(
        advertiserId: String,
        storeAuthorizedBcId: String,
        storeId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Create {
        try await self.contract.gmvMax.exclusiveAuthorization.create(
            TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Request.Create(advertiserId: advertiserId, storeAuthorizedBcId: storeAuthorizedBcId, storeId: storeId)
        )
    }

    public func get(advertiserId: String, storeId: String, storeAuthorizedBcId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Reply.Get {
        try await self.contract.gmvMax.exclusiveAuthorization.get(
            TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Request.GetQuery(advertiserId: advertiserId, storeId: storeId, storeAuthorizedBcId: storeAuthorizedBcId)
        )
    }
}
