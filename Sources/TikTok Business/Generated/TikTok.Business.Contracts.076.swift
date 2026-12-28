public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Comment: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var comment: TikTok.Business.Path.Comment { .init(contract: contract) }
}

extension TikTok.Business.Path.Comment {
    public func delete(
        adId: String,
        advertiserId: String,
        commentId: String,
        identityId: String,
        identityType: TikTokBusinessContracts2.Comment.Request.Delete.IdentityType,
        tiktokItemId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Reply.Delete {
        try await self.contract.comment.delete(
            TikTokBusinessContracts2.Comment.Request.Delete(
                adId: adId,
                advertiserId: advertiserId,
                commentId: commentId,
                identityId: identityId,
                identityType: identityType,
                tiktokItemId: tiktokItemId
            )
        )
    }

    public func list(
        advertiserId: String,
        startTime: String,
        endTime: String,
        searchValue: String,
        sortField: TikTokBusinessContracts2.Comment.Request.ListQuery.SortField? = nil,
        sortType: TikTokBusinessContracts2.Comment.Request.ListQuery.SortType? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        commentType: JSON.Text<[TikTokBusinessContracts2.Comment.Request.ListQuery.CommentType]>? = nil,
        commentStatus: JSON.Text<[TikTokBusinessContracts2.Comment.Request.ListQuery.CommentStatus]>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Reply.List {
        try await self.contract.comment.list(
            TikTokBusinessContracts2.Comment.Request.ListQuery(
                advertiserId: advertiserId,
                startTime: startTime,
                endTime: endTime,
                searchValue: searchValue,
                sortField: sortField,
                sortType: sortType,
                page: page,
                pageSize: pageSize,
                commentType: commentType,
                commentStatus: commentStatus
            )
        )
    }

    public func post(
        adId: String,
        advertiserId: String,
        commentId: String,
        commentType: TikTokBusinessContracts2.Comment.Request.Post.CommentType,
        identityId: String,
        identityType: TikTokBusinessContracts2.Comment.Request.Post.IdentityType,
        text: String,
        tiktokItemId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Reply.Post {
        try await self.contract.comment.post(
            TikTokBusinessContracts2.Comment.Request.Post(
                adId: adId,
                advertiserId: advertiserId,
                commentId: commentId,
                commentType: commentType,
                identityId: identityId,
                identityType: identityType,
                text: text,
                tiktokItemId: tiktokItemId
            )
        )
    }

    public func reference(
        advertiserId: String,
        commentId: String,
        commentType: TikTokBusinessContracts2.Comment.Request.ReferenceQuery.CommentType,
        originalCommentId: String? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Reply.Reference {
        try await self.contract.comment.reference(
            TikTokBusinessContracts2.Comment.Request.ReferenceQuery(
                advertiserId: advertiserId,
                commentId: commentId,
                commentType: commentType,
                originalCommentId: originalCommentId,
                page: page,
                pageSize: pageSize
            )
        )
    }
}
