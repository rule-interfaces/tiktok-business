public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct App: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var app: TikTok.Business.Path.App { .init(contract: contract) }
}

extension TikTok.Business.Path.App {
    public func create(
        advertiserId: String,
        downloadUrl: String,
        enableRetargeting: TikTokBusinessContracts2.App.Request.Create.EnableRetargeting? = nil,
        partner: TikTokBusinessContracts2.App.Request.Create.Partner? = nil,
        trackingUrl: TikTokBusinessContracts2.App.Request.Create.TrackingUrl? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.Reply.Create {
        try await self.contract.app.create(
            TikTokBusinessContracts2.App.Request.Create(advertiserId: advertiserId, downloadUrl: downloadUrl, enableRetargeting: enableRetargeting, partner: partner, trackingUrl: trackingUrl)
        )
    }

    public func info(advertiserId: String, appId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.Reply.Info {
        try await self.contract.app.info(TikTokBusinessContracts2.App.Request.InfoQuery(advertiserId: advertiserId, appId: appId))
    }

    public func list(advertiserId: String, appPlatformIds: JSON.Text<[String]>? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.Reply.List {
        try await self.contract.app.list(TikTokBusinessContracts2.App.Request.ListQuery(advertiserId: advertiserId, appPlatformIds: appPlatformIds))
    }

    public func update(
        advertiserId: String,
        appId: String,
        downloadUrl: String? = nil,
        enableRetargeting: TikTokBusinessContracts2.App.Request.Update.EnableRetargeting? = nil,
        partner: TikTokBusinessContracts2.App.Request.Update.Partner? = nil,
        platform: TikTokBusinessContracts2.App.Request.Update.Platform? = nil,
        trackingUrl: TikTokBusinessContracts2.App.Request.Update.TrackingUrl? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.Reply.Update {
        try await self.contract.app.update(
            TikTokBusinessContracts2.App.Request.Update(
                advertiserId: advertiserId,
                appId: appId,
                downloadUrl: downloadUrl,
                enableRetargeting: enableRetargeting,
                partner: partner,
                platform: platform,
                trackingUrl: trackingUrl
            )
        )
    }
}
