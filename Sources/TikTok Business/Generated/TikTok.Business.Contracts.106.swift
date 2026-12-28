public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Optimizer.Rule {
    public struct Result: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Optimizer.Rule {
    public var result: TikTok.Business.Path.Optimizer.Rule.Result { .init(contract: contract) }
}

extension TikTok.Business.Path.Optimizer.Rule.Result {
    public func get(
        advertiserId: String,
        resultDetail: JSON.Text<[TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.ResultDetail]>,
        lang: TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.Lang? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.Get {
        try await self.contract.optimizer.rule.result.get(TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery(advertiserId: advertiserId, resultDetail: resultDetail, lang: lang))
    }

    public func list(
        advertiserId: String,
        filtering: JSON.Text<TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery.Filtering>? = nil,
        lang: TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery.Lang? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Result.Reply.List {
        try await self.contract.optimizer.rule.result.list(
            TikTokBusinessContracts2.Optimizer.Rule.Result.Request.ListQuery(advertiserId: advertiserId, filtering: filtering, lang: lang, page: page, pageSize: pageSize)
        )
    }
}
