public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Tool {
    public struct Hashtag: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool {
    public var hashtag: TikTok.Business.Path.Tool.Hashtag { .init(contract: contract) }
}

extension TikTok.Business.Path.Tool.Hashtag {
    public func get(advertiserId: String, keywordIds: JSON.Text<[String]>) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Hashtag.Reply.Get {
        try await self.contract.tool.hashtag.get(TikTokBusinessContracts1.Tool.Hashtag.Request.GetQuery(advertiserId: advertiserId, keywordIds: keywordIds))
    }

    public func recommend(
        advertiserId: String,
        keywords: JSON.Text<[String]>,
        operator: TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery.Operator? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Hashtag.Reply.Recommend {
        try await self.contract.tool.hashtag.recommend(TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery(advertiserId: advertiserId, keywords: keywords, operator: `operator`))
    }
}
