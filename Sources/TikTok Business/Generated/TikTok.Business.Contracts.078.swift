public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Comment {
    public struct Task: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Comment {
    public var task: TikTok.Business.Path.Comment.Task { .init(contract: contract) }
}

extension TikTok.Business.Path.Comment.Task {
    public func check(
        taskId: String,
        advertiserId: String,
        source: TikTokBusinessContracts2.Comment.Task.Request.CheckQuery.Source? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Task.Reply.Check {
        try await self.contract.comment.task.check(TikTokBusinessContracts2.Comment.Task.Request.CheckQuery(taskId: taskId, advertiserId: advertiserId, source: source))
    }

    public func create(
        advertiserId: String,
        endTime: String,
        searchValue: String,
        startTime: String,
        commentIds: [String]? = nil,
        commentStatus: [TikTokBusinessContracts2.Comment.Task.Request.Create.CommentStatus]? = nil,
        commentType: [TikTokBusinessContracts2.Comment.Task.Request.Create.CommentType]? = nil,
        lang: TikTokBusinessContracts2.Comment.Task.Request.Create.Lang? = nil,
        sortField: TikTokBusinessContracts2.Comment.Task.Request.Create.SortField? = nil,
        sortType: TikTokBusinessContracts2.Comment.Task.Request.Create.SortType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Comment.Task.Reply.Create {
        try await self.contract.comment.task.create(
            TikTokBusinessContracts2.Comment.Task.Request.Create(
                advertiserId: advertiserId,
                endTime: endTime,
                searchValue: searchValue,
                startTime: startTime,
                commentIds: commentIds,
                commentStatus: commentStatus,
                commentType: commentType,
                lang: lang,
                sortField: sortField,
                sortType: sortType
            )
        )
    }
}
