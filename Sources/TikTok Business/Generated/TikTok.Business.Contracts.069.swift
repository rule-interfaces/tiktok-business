public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Catalog {
    public struct Feed: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Catalog {
    public var feed: TikTok.Business.Path.Catalog.Feed { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog.Feed {
    public func create(
        bcId: String,
        catalogId: String,
        feedName: String,
        updateMode: TikTokBusinessContracts2.Catalog.Feed.Request.Create.UpdateMode,
        scheduleParam: TikTokBusinessContracts2.Catalog.Feed.Request.Create.ScheduleParam? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Feed.Reply.Create {
        try await self.contract.catalog.feed.create(
            TikTokBusinessContracts2.Catalog.Feed.Request.Create(bcId: bcId, catalogId: catalogId, feedName: feedName, updateMode: updateMode, scheduleParam: scheduleParam)
        )
    }

    public func delete(bcId: String, catalogId: String, feedId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Feed.Reply.Delete {
        try await self.contract.catalog.feed.delete(TikTokBusinessContracts2.Catalog.Feed.Request.Delete(bcId: bcId, catalogId: catalogId, feedId: feedId))
    }

    public func get(bcId: String, catalogId: String, feedId: String? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Feed.Reply.Get {
        try await self.contract.catalog.feed.get(TikTokBusinessContracts2.Catalog.Feed.Request.GetQuery(bcId: bcId, catalogId: catalogId, feedId: feedId))
    }

    public func log(
        bcId: String,
        catalogId: String,
        feedId: String,
        contextInfo: JSON.Text<TikTokBusinessContracts2.Catalog.Feed.Request.LogQuery.ContextInfo>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Feed.Reply.Log {
        try await self.contract.catalog.feed.log(TikTokBusinessContracts2.Catalog.Feed.Request.LogQuery(bcId: bcId, catalogId: catalogId, feedId: feedId, contextInfo: contextInfo))
    }

    public func update(
        bcId: String,
        catalogId: String,
        feedId: String,
        feedName: String,
        updateMode: TikTokBusinessContracts2.Catalog.Feed.Request.Update.UpdateMode,
        scheduleParam: TikTokBusinessContracts2.Catalog.Feed.Request.Update.ScheduleParam? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Feed.Reply.Update {
        try await self.contract.catalog.feed.update(
            TikTokBusinessContracts2.Catalog.Feed.Request.Update(bcId: bcId, catalogId: catalogId, feedId: feedId, feedName: feedName, updateMode: updateMode, scheduleParam: scheduleParam)
        )
    }
}
