public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Tool {
    public struct InterestKeyword: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool {
    public var interestKeyword: TikTok.Business.Path.Tool.InterestKeyword { .init(contract: contract) }
}

extension TikTok.Business.Path.Tool.InterestKeyword {
    public func recommend(
        advertiserId: String,
        keyword: String,
        language: TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.Language? = nil,
        limit: Int64? = nil,
        mode: TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.Mode? = nil,
        audienceType: TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery.AudienceType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Recommend {
        try await self.contract.tool.interestKeyword.recommend(
            TikTokBusinessContracts1.Tool.InterestKeyword.Request.RecommendQuery(advertiserId: advertiserId, keyword: keyword, language: language, limit: limit, mode: mode, audienceType: audienceType)
        )
    }

    public func get(
        advertiserId: String,
        filtering: JSON.Text<TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.Filtering>? = nil,
        keywordQuery: JSON.Text<[TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery.KeywordQuery]>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.InterestKeyword.Reply.Get {
        try await self.contract.tool.interestKeyword.get(TikTokBusinessContracts1.Tool.InterestKeyword.Request.GetQuery(advertiserId: advertiserId, filtering: filtering, keywordQuery: keywordQuery))
    }
}
