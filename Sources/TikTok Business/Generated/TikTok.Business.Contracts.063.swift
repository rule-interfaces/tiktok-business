public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Blockedword: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var blockedword: TikTok.Business.Path.Blockedword { .init(contract: contract) }
}

extension TikTok.Business.Path.Blockedword {
    public func check(advertiserId: String, blockedWords: JSON.Text<[String]>) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Reply.Check {
        try await self.contract.blockedword.check(TikTokBusinessContracts2.Blockedword.Request.CheckQuery(advertiserId: advertiserId, blockedWords: blockedWords))
    }

    public func create(advertiserId: String, blockedWords: [String]) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Reply.Create {
        try await self.contract.blockedword.create(TikTokBusinessContracts2.Blockedword.Request.Create(advertiserId: advertiserId, blockedWords: blockedWords))
    }

    public func delete(advertiserId: String, blockedWords: [String]) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Reply.Delete {
        try await self.contract.blockedword.delete(TikTokBusinessContracts2.Blockedword.Request.Delete(advertiserId: advertiserId, blockedWords: blockedWords))
    }

    public func list(
        advertiserId: String,
        pageInfo: JSON.Text<TikTokBusinessContracts2.Blockedword.Request.ListQuery.PageInfo>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Reply.List {
        try await self.contract.blockedword.list(TikTokBusinessContracts2.Blockedword.Request.ListQuery(advertiserId: advertiserId, pageInfo: pageInfo))
    }

    public func update(advertiserId: String, newWord: String, oldWord: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Reply.Update {
        try await self.contract.blockedword.update(TikTokBusinessContracts2.Blockedword.Request.Update(advertiserId: advertiserId, newWord: newWord, oldWord: oldWord))
    }
}
