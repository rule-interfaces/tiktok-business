public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.GmvMax {
    public struct OccupiedCustomShopAds: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.GmvMax {
    public var occupiedCustomShopAds: TikTok.Business.Path.GmvMax.OccupiedCustomShopAds { .init(contract: contract) }
}

extension TikTok.Business.Path.GmvMax.OccupiedCustomShopAds {
    public func list(
        advertiserId: String,
        storeId: String,
        assetIds: JSON.Text<[String]>,
        occupiedAssetType: TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery.OccupiedAssetType
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Reply.List {
        try await self.contract.gmvMax.occupiedCustomShopAds.list(
            TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery(advertiserId: advertiserId, storeId: storeId, assetIds: assetIds, occupiedAssetType: occupiedAssetType)
        )
    }
}
