public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Pixel: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var pixel: TikTok.Business.Path.Pixel { .init(contract: contract) }
}

extension TikTok.Business.Path.Pixel {
    public func batch(batch: [TikTokBusinessContracts1.Pixel.Request.Batch.BatchValue], pixelCode: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Reply.Batch {
        try await self.contract.pixel.batch(TikTokBusinessContracts1.Pixel.Request.Batch(batch: batch, pixelCode: pixelCode))
    }

    public func track(
        event: String,
        pixelCode: String,
        context: TikTokBusinessContracts1.Pixel.Request.Track.Context? = nil,
        eventId: String? = nil,
        properties: TikTokBusinessContracts1.Pixel.Request.Track.Properties? = nil,
        timestamp: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Reply.Track {
        try await self.contract.pixel.track(
            TikTokBusinessContracts1.Pixel.Request.Track(event: event, pixelCode: pixelCode, context: context, eventId: eventId, properties: properties, timestamp: timestamp)
        )
    }

    public func create(
        advertiserId: String,
        pixelName: String,
        partnerName: String? = nil,
        pixelCategory: TikTokBusinessContracts1.Pixel.Request.Create.PixelCategory? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Reply.Create {
        try await self.contract.pixel.create(TikTokBusinessContracts1.Pixel.Request.Create(advertiserId: advertiserId, pixelName: pixelName, partnerName: partnerName, pixelCategory: pixelCategory))
    }

    public func list(
        advertiserId: String,
        pixelId: String? = nil,
        code: String? = nil,
        name: String? = nil,
        orderBy: TikTokBusinessContracts1.Pixel.Request.ListQuery.OrderBy? = nil,
        filtering: JSON.Text<TikTokBusinessContracts1.Pixel.Request.ListQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Reply.List {
        try await self.contract.pixel.list(
            TikTokBusinessContracts1.Pixel.Request.ListQuery(
                advertiserId: advertiserId,
                pixelId: pixelId,
                code: code,
                name: name,
                orderBy: orderBy,
                filtering: filtering,
                page: page,
                pageSize: pageSize
            )
        )
    }

    public func update(
        advertiserId: String,
        pixelId: String,
        pixelName: String,
        advancedMatchingFields: TikTokBusinessContracts1.Pixel.Request.Update.AdvancedMatchingFields? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Reply.Update {
        try await self.contract.pixel.update(
            TikTokBusinessContracts1.Pixel.Request.Update(advertiserId: advertiserId, pixelId: pixelId, pixelName: pixelName, advancedMatchingFields: advancedMatchingFields)
        )
    }
}
