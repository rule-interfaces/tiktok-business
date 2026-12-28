public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Blockedword {
    public struct Task: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Blockedword {
    public var task: TikTok.Business.Path.Blockedword.Task { .init(contract: contract) }
}

extension TikTok.Business.Path.Blockedword.Task {
    public func check(taskId: String, advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Task.Reply.Check {
        try await self.contract.blockedword.task.check(TikTokBusinessContracts2.Blockedword.Task.Request.CheckQuery(taskId: taskId, advertiserId: advertiserId))
    }

    public func create(
        advertiserId: String,
        blockedWords: [String]? = nil,
        lang: TikTokBusinessContracts2.Blockedword.Task.Request.Create.Lang? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Blockedword.Task.Reply.Create {
        try await self.contract.blockedword.task.create(TikTokBusinessContracts2.Blockedword.Task.Request.Create(advertiserId: advertiserId, blockedWords: blockedWords, lang: lang))
    }
}
