public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Creative {
    public struct Asset: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Creative {
    public var asset: TikTok.Business.Path.Creative.Asset { .init(contract: contract) }
}

extension TikTok.Business.Path.Creative.Asset {
    public func delete(advertiserId: String, imageIds: [String]? = nil, videoIds: [String]? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Asset.Reply.Delete {
        try await self.contract.creative.asset.delete(TikTokBusinessContracts2.Creative.Asset.Request.Delete(advertiserId: advertiserId, imageIds: imageIds, videoIds: videoIds))
    }

    public func share(
        advertiserId: String,
        materialIds: [String],
        sharedAdvertiserIds: [String],
        assetType: TikTokBusinessContracts2.Creative.Asset.Request.Share.AssetType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Asset.Reply.Share {
        try await self.contract.creative.asset.share(
            TikTokBusinessContracts2.Creative.Asset.Request.Share(advertiserId: advertiserId, materialIds: materialIds, sharedAdvertiserIds: sharedAdvertiserIds, assetType: assetType)
        )
    }
}
