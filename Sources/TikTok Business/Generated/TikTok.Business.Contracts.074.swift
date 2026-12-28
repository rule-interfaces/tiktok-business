public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Catalog.Set {
    public struct Product: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Catalog.Set {
    public var product: TikTok.Business.Path.Catalog.Set.Product { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog.Set.Product {
    public func get(
        bcId: String,
        catalogId: String,
        productSetId: String,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Set.ProductValue.Reply.Get {
        try await self.contract.catalog.set.productValue.get(
            TikTokBusinessContracts2.Catalog.Set.ProductValue.Request.GetQuery(bcId: bcId, catalogId: catalogId, productSetId: productSetId, page: page, pageSize: pageSize)
        )
    }
}
