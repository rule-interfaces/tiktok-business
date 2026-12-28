public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Catalog {
    public struct Lexicon: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Catalog {
    public var lexicon: TikTok.Business.Path.Catalog.Lexicon { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog.Lexicon {
    public func get(catalogId: String, bcId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Lexicon.Reply.Get {
        try await self.contract.catalog.lexicon.get(TikTokBusinessContracts2.Catalog.Lexicon.Request.GetQuery(catalogId: catalogId, bcId: bcId))
    }
}
