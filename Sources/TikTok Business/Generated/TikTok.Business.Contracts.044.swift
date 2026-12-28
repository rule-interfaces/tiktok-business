public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Oauth2 {
    public struct Advertiser: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Oauth2 {
    public var advertiser: TikTok.Business.Path.Oauth2.Advertiser { .init(contract: contract) }
}

extension TikTok.Business.Path.Oauth2.Advertiser {
    public func get(appId: String, secret: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Oauth2.Advertiser.Reply.Get {
        try await self.contract.oauth2.advertiser.get(TikTokBusinessContracts1.Oauth2.Advertiser.Request.GetQuery(appId: appId, secret: secret))
    }
}
