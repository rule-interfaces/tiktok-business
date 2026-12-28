public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Creative {
    public struct Portfolio: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Creative {
    public var portfolio: TikTok.Business.Path.Creative.Portfolio { .init(contract: contract) }
}

extension TikTok.Business.Path.Creative.Portfolio {
    public func create(
        advertiserId: String,
        portfolioContent: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent],
        creativePortfolioType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.CreativePortfolioType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Portfolio.Reply.Create {
        try await self.contract.creative.portfolio.create(
            TikTokBusinessContracts2.Creative.Portfolio.Request.Create(advertiserId: advertiserId, portfolioContent: portfolioContent, creativePortfolioType: creativePortfolioType)
        )
    }

    public func get(advertiserId: String, creativePortfolioId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Portfolio.Reply.Get {
        try await self.contract.creative.portfolio.get(TikTokBusinessContracts2.Creative.Portfolio.Request.GetQuery(advertiserId: advertiserId, creativePortfolioId: creativePortfolioId))
    }

    public func list(
        advertiserId: String,
        filtering: JSON.Text<TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Portfolio.Reply.List {
        try await self.contract.creative.portfolio.list(TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery(advertiserId: advertiserId, filtering: filtering, page: page, pageSize: pageSize))
    }
}
