public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Catalog: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var catalog: TikTok.Business.Path.Catalog { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog {
    public func capitalize(advertiserId: String, bcId: String, catalogId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Capitalize {
        try await self.contract.catalog.capitalize(TikTokBusinessContracts2.Catalog.Request.Capitalize(advertiserId: advertiserId, bcId: bcId, catalogId: catalogId))
    }

    public func create(
        bcId: String,
        catalogConf: TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf,
        catalogType: TikTokBusinessContracts2.Catalog.Request.Create.CatalogType,
        name: String,
        creativeAssetType: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Create {
        try await self.contract.catalog.create(
            TikTokBusinessContracts2.Catalog.Request.Create(bcId: bcId, catalogConf: catalogConf, catalogType: catalogType, name: name, creativeAssetType: creativeAssetType)
        )
    }

    public func delete(bcId: String, catalogId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Delete {
        try await self.contract.catalog.delete(TikTokBusinessContracts2.Catalog.Request.Delete(bcId: bcId, catalogId: catalogId))
    }

    public func get(bcId: String, catalogId: String? = nil, page: Int64? = nil, pageSize: Int64? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Get {
        try await self.contract.catalog.get(TikTokBusinessContracts2.Catalog.Request.GetQuery(bcId: bcId, catalogId: catalogId, page: page, pageSize: pageSize))
    }

    public func overview(catalogId: String, bcId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Overview {
        try await self.contract.catalog.overview(TikTokBusinessContracts2.Catalog.Request.OverviewQuery(catalogId: catalogId, bcId: bcId))
    }

    public func update(bcId: String, catalogId: String, name: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Update {
        try await self.contract.catalog.update(TikTokBusinessContracts2.Catalog.Request.Update(bcId: bcId, catalogId: catalogId, name: name))
    }
}
