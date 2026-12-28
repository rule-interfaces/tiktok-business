public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Catalog {
    public struct LocationCurrency: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Catalog {
    public var locationCurrency: TikTok.Business.Path.Catalog.LocationCurrency { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog.LocationCurrency {
    public func get() async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.LocationCurrency.Reply.Get { try await self.contract.catalog.locationCurrency.get() }
}
