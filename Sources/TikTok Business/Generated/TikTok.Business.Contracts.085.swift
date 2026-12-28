public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Discovery: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var discovery: TikTok.Business.Path.Discovery { .init(contract: contract) }
}

extension TikTok.Business.Path.Discovery {
    public func detail(
        hashtagId: String,
        countryCode: String,
        dateRange: TikTokBusinessContracts2.Discovery.Request.DetailQuery.DateRange,
        advertiserId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Discovery.Reply.Detail {
        try await self.contract.discovery.detail(
            TikTokBusinessContracts2.Discovery.Request.DetailQuery(hashtagId: hashtagId, countryCode: countryCode, dateRange: dateRange, advertiserId: advertiserId)
        )
    }

    public func trendingList(
        advertiserId: String,
        countryCode: String? = nil,
        categoryName: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.CategoryName? = nil,
        dateRange: TikTokBusinessContracts2.Discovery.Request.TrendingListQuery.DateRange? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Discovery.Reply.TrendingList {
        try await self.contract.discovery.trendingList(
            TikTokBusinessContracts2.Discovery.Request.TrendingListQuery(advertiserId: advertiserId, countryCode: countryCode, categoryName: categoryName, dateRange: dateRange)
        )
    }
}
