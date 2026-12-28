public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Catalog {
    public struct EventsourceBind: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Catalog {
    public var eventsourceBind: TikTok.Business.Path.Catalog.EventsourceBind { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog.EventsourceBind {
    public func get(catalogId: String, bcId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.EventsourceBind.Reply.Get {
        try await self.contract.catalog.eventsourceBind.get(TikTokBusinessContracts2.Catalog.EventsourceBind.Request.GetQuery(catalogId: catalogId, bcId: bcId))
    }
}
