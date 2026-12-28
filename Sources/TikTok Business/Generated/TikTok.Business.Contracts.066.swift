public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Catalog {
    public struct AvailableCountry: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Catalog {
    public var availableCountry: TikTok.Business.Path.Catalog.AvailableCountry { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog.AvailableCountry {
    public func get(bcId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.AvailableCountry.Reply.Get {
        try await self.contract.catalog.availableCountry.get(TikTokBusinessContracts2.Catalog.AvailableCountry.Request.GetQuery(bcId: bcId))
    }
}
