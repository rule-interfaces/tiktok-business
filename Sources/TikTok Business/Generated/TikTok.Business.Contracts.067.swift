public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Catalog {
    public struct Eventsource: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Catalog {
    public var eventsource: TikTok.Business.Path.Catalog.Eventsource { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog.Eventsource {
    public func bind(
        advertiserId: String,
        bcId: String,
        catalogId: String,
        appId: String? = nil,
        pixelCode: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Eventsource.Reply.Bind {
        try await self.contract.catalog.eventsource.bind(
            TikTokBusinessContracts2.Catalog.Eventsource.Request.Bind(advertiserId: advertiserId, bcId: bcId, catalogId: catalogId, appId: appId, pixelCode: pixelCode)
        )
    }

    public func unbind(
        advertiserId: String,
        bcId: String,
        catalogId: String,
        appId: String? = nil,
        pixelCode: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Eventsource.Reply.Unbind {
        try await self.contract.catalog.eventsource.unbind(
            TikTokBusinessContracts2.Catalog.Eventsource.Request.Unbind(advertiserId: advertiserId, bcId: bcId, catalogId: catalogId, appId: appId, pixelCode: pixelCode)
        )
    }
}
