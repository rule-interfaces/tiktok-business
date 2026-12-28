public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Pixel {
    public struct Event: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Pixel {
    public var event: TikTok.Business.Path.Pixel.Event { .init(contract: contract) }
}

extension TikTok.Business.Path.Pixel.Event {
    public func create(
        advertiserId: String,
        pixelEvents: [TikTokBusinessContracts1.Pixel.Event.Request.Create.PixelEvents],
        pixelId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Event.Reply.Create {
        try await self.contract.pixel.event.create(TikTokBusinessContracts1.Pixel.Event.Request.Create(advertiserId: advertiserId, pixelEvents: pixelEvents, pixelId: pixelId))
    }

    public func delete(advertiserId: String, eventId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Event.Reply.Delete {
        try await self.contract.pixel.event.delete(TikTokBusinessContracts1.Pixel.Event.Request.Delete(advertiserId: advertiserId, eventId: eventId))
    }

    public func stats(
        advertiserId: String,
        pixelIds: JSON.Text<[String]>,
        dateRange: JSON.Text<TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery.DateRange>
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Event.Reply.Stats {
        try await self.contract.pixel.event.stats(TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery(advertiserId: advertiserId, pixelIds: pixelIds, dateRange: dateRange))
    }

    public func update(
        advertiserId: String,
        eventId: String,
        currency: TikTokBusinessContracts1.Pixel.Event.Request.Update.Currency? = nil,
        currencyValue: String? = nil,
        eventName: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Pixel.Event.Reply.Update {
        try await self.contract.pixel.event.update(
            TikTokBusinessContracts1.Pixel.Event.Request.Update(advertiserId: advertiserId, eventId: eventId, currency: currency, currencyValue: currencyValue, eventName: eventName)
        )
    }
}
