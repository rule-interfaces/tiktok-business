public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Identity {
    public struct Video: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Identity {
    public var video: TikTok.Business.Path.Identity.Video { .init(contract: contract) }
}

extension TikTok.Business.Path.Identity.Video {
    public func info(
        advertiserId: String,
        identityType: TikTokBusinessContracts1.Identity.Video.Request.InfoQuery.IdentityType,
        identityId: String,
        itemId: String,
        identityAuthorizedBcId: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Identity.Video.Reply.Info {
        try await self.contract.identity.video.info(
            TikTokBusinessContracts1.Identity.Video.Request.InfoQuery(
                advertiserId: advertiserId,
                identityType: identityType,
                identityId: identityId,
                itemId: itemId,
                identityAuthorizedBcId: identityAuthorizedBcId
            )
        )
    }
}
