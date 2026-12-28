public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Search: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var search: TikTok.Business.Path.Search { .init(contract: contract) }
}

extension TikTok.Business.Path.Search {
    public func region(advertiserId: String, language: String? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Search.Reply.Region {
        try await self.contract.search.region(TikTokBusinessContracts3.Search.Request.RegionQuery(advertiserId: advertiserId, language: language))
    }
}
