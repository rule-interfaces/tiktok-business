public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Oauth2: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var oauth2: TikTok.Business.Path.Oauth2 { .init(contract: contract) }
}

extension TikTok.Business.Path.Oauth2 {
    public func accessToken(appId: String, authCode: String, secret: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Oauth2.Reply.AccessToken {
        try await self.contract.oauth2.accessToken(TikTokBusinessContracts1.Oauth2.Request.AccessToken(appId: appId, authCode: authCode, secret: secret))
    }
}
