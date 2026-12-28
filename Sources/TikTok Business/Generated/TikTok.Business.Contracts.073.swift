public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Catalog {
    public struct Set: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Catalog {
    public var set: TikTok.Business.Path.Catalog.Set { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog.Set {
    public func delete(bcId: String, catalogId: String, productSetIds: [String]) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Set.Reply.Delete {
        try await self.contract.catalog.set.delete(TikTokBusinessContracts2.Catalog.Set.Request.Delete(bcId: bcId, catalogId: catalogId, productSetIds: productSetIds))
    }

    public func get(
        catalogId: String,
        bcId: String,
        productSetId: String? = nil,
        returnProductCount: Bool? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Set.Reply.Get {
        try await self.contract.catalog.set.get(
            TikTokBusinessContracts2.Catalog.Set.Request.GetQuery(catalogId: catalogId, bcId: bcId, productSetId: productSetId, returnProductCount: returnProductCount)
        )
    }

    public func update(
        bcId: String,
        catalogId: String,
        productSetId: String,
        conditions: TikTokBusinessContracts2.Catalog.Set.Request.Update.Conditions? = nil,
        productSetName: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Set.Reply.Update {
        try await self.contract.catalog.set.update(
            TikTokBusinessContracts2.Catalog.Set.Request.Update(bcId: bcId, catalogId: catalogId, productSetId: productSetId, conditions: conditions, productSetName: productSetName)
        )
    }
}
