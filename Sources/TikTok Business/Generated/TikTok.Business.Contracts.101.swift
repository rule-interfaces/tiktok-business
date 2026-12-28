public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.GmvMax {
    public struct Store: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.GmvMax {
    public var store: TikTok.Business.Path.GmvMax.Store { .init(contract: contract) }
}

extension TikTok.Business.Path.GmvMax.Store {
    public func list(advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Store.Reply.List {
        try await self.contract.gmvMax.store.list(TikTokBusinessContracts2.GmvMax.Store.Request.ListQuery(advertiserId: advertiserId))
    }

    public func shopAdUsageCheck(advertiserId: String, storeId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Store.Reply.ShopAdUsageCheck {
        try await self.contract.gmvMax.store.shopAdUsageCheck(TikTokBusinessContracts2.GmvMax.Store.Request.ShopAdUsageCheckQuery(advertiserId: advertiserId, storeId: storeId))
    }
}
