public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Creative {
    public struct ShareableLink: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Creative {
    public var shareableLink: TikTok.Business.Path.Creative.ShareableLink { .init(contract: contract) }
}

extension TikTok.Business.Path.Creative.ShareableLink {
    public func create(
        sharedAssets: [TikTokBusinessContracts2.Creative.ShareableLink.Request.Create.SharedAssets],
        sharer: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.ShareableLink.Reply.Create {
        try await self.contract.creative.shareableLink.create(TikTokBusinessContracts2.Creative.ShareableLink.Request.Create(sharedAssets: sharedAssets, sharer: sharer))
    }
}
