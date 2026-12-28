public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Term: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var term: TikTok.Business.Path.Term { .init(contract: contract) }
}

extension TikTok.Business.Path.Term {
    public func check(advertiserId: String, termType: TikTokBusinessContracts3.Term.Request.CheckQuery.TermType) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Term.Reply.Check {
        try await self.contract.term.check(TikTokBusinessContracts3.Term.Request.CheckQuery(advertiserId: advertiserId, termType: termType))
    }

    public func confirm(advertiserId: String, termType: TikTokBusinessContracts3.Term.Request.Confirm.TermType) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Term.Reply.Confirm {
        try await self.contract.term.confirm(TikTokBusinessContracts3.Term.Request.Confirm(advertiserId: advertiserId, termType: termType))
    }

    public func get(
        advertiserId: String,
        termType: TikTokBusinessContracts3.Term.Request.GetQuery.TermType,
        lang: TikTokBusinessContracts3.Term.Request.GetQuery.Lang? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Term.Reply.Get {
        try await self.contract.term.get(TikTokBusinessContracts3.Term.Request.GetQuery(advertiserId: advertiserId, termType: termType, lang: lang))
    }
}
