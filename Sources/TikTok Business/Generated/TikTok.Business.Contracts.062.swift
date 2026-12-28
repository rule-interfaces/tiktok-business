public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Audience {
    public struct Insight: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Audience {
    public var insight: TikTok.Business.Path.Audience.Insight { .init(contract: contract) }
}

extension TikTok.Business.Path.Audience.Insight {
    public func overlap(
        advertiserId: String,
        benchmarkCustomAudienceId: String,
        comparisonCustomAudienceIds: JSON.Text<[String]>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Audience.Insight.Reply.Overlap {
        try await self.contract.audience.insight.overlap(
            TikTokBusinessContracts2.Audience.Insight.Request.OverlapQuery(
                advertiserId: advertiserId,
                benchmarkCustomAudienceId: benchmarkCustomAudienceId,
                comparisonCustomAudienceIds: comparisonCustomAudienceIds
            )
        )
    }
}
