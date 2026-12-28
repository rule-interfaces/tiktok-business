public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Optimizer {
    public struct Rule: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Optimizer {
    public var rule: TikTok.Business.Path.Optimizer.Rule { .init(contract: contract) }
}

extension TikTok.Business.Path.Optimizer.Rule {
    public func batchBind(
        advertiserId: String,
        bindInfo: [TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind.BindInfo],
        lang: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Reply.BatchBind {
        try await self.contract.optimizer.rule.batchBind(TikTokBusinessContracts2.Optimizer.Rule.Request.BatchBind(advertiserId: advertiserId, bindInfo: bindInfo, lang: lang))
    }

    public func create(
        advertiserId: String,
        rules: [TikTokBusinessContracts2.Optimizer.Rule.Request.Create.Rules],
        lang: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Reply.Create {
        try await self.contract.optimizer.rule.create(TikTokBusinessContracts2.Optimizer.Rule.Request.Create(advertiserId: advertiserId, rules: rules, lang: lang))
    }

    public func get(advertiserId: String, ruleIds: JSON.Text<[String]>) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Reply.Get {
        try await self.contract.optimizer.rule.get(TikTokBusinessContracts2.Optimizer.Rule.Request.GetQuery(advertiserId: advertiserId, ruleIds: ruleIds))
    }

    public func list(
        advertiserId: String,
        filtering: JSON.Text<TikTokBusinessContracts2.Optimizer.Rule.Request.ListQuery.Filtering>? = nil,
        tzone: String? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Reply.List {
        try await self.contract.optimizer.rule.list(
            TikTokBusinessContracts2.Optimizer.Rule.Request.ListQuery(advertiserId: advertiserId, filtering: filtering, tzone: tzone, page: page, pageSize: pageSize)
        )
    }

    public func update(
        advertiserId: String,
        rules: [TikTokBusinessContracts2.Optimizer.Rule.Request.Update.Rules],
        lang: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Optimizer.Rule.Reply.Update {
        try await self.contract.optimizer.rule.update(TikTokBusinessContracts2.Optimizer.Rule.Request.Update(advertiserId: advertiserId, rules: rules, lang: lang))
    }
}
