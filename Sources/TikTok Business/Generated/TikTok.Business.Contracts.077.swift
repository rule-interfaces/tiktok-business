public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Comment {
    public struct Status: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Comment {
    public var status: TikTok.Business.Path.Comment.Status { .init(contract: contract) }
}

extension TikTok.Business.Path.Comment.Status {
    public func update(
        advertiserId: String,
        commentIds: [String],
        operation: TikTokBusinessContracts2.Comment.Status.Request.Update.Operation,
        adType: TikTokBusinessContracts2.Comment.Status.Request.Update.AdType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Status.Reply.Update {
        try await self.contract.comment.status.update(TikTokBusinessContracts2.Comment.Status.Request.Update(advertiserId: advertiserId, commentIds: commentIds, operation: operation, adType: adType))
    }
}
