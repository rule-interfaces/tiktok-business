public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct Asset: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var asset: TikTok.Business.Path.Bc.Asset { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Asset {
    public func assign(
        assetId: String,
        assetType: TikTokBusinessContracts1.Bc.Asset.Request.Assign.AssetType,
        bcId: String,
        userId: String,
        advertiserRole: TikTokBusinessContracts1.Bc.Asset.Request.Assign.AdvertiserRole? = nil,
        catalogRole: TikTokBusinessContracts1.Bc.Asset.Request.Assign.CatalogRole? = nil,
        formLibraryRole: String? = nil,
        storeRole: TikTokBusinessContracts1.Bc.Asset.Request.Assign.StoreRole? = nil,
        ttAccountRoles: [TikTokBusinessContracts1.Bc.Asset.Request.Assign.TtAccountRoles]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Reply.Assign {
        try await self.contract.bc.asset.assign(
            TikTokBusinessContracts1.Bc.Asset.Request.Assign(
                assetId: assetId,
                assetType: assetType,
                bcId: bcId,
                userId: userId,
                advertiserRole: advertiserRole,
                catalogRole: catalogRole,
                formLibraryRole: formLibraryRole,
                storeRole: storeRole,
                ttAccountRoles: ttAccountRoles
            )
        )
    }

    public func get(
        bcId: String,
        assetType: TikTokBusinessContracts1.Bc.Asset.Request.GetQuery.AssetType,
        childBcId: String? = nil,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.Asset.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Reply.Get {
        try await self.contract.bc.asset.get(
            TikTokBusinessContracts1.Bc.Asset.Request.GetQuery(bcId: bcId, assetType: assetType, childBcId: childBcId, filtering: filtering, page: page, pageSize: pageSize)
        )
    }

    public func unassign(
        assetId: String,
        assetType: TikTokBusinessContracts1.Bc.Asset.Request.Unassign.AssetType,
        bcId: String,
        userId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Reply.Unassign {
        try await self.contract.bc.asset.unassign(TikTokBusinessContracts1.Bc.Asset.Request.Unassign(assetId: assetId, assetType: assetType, bcId: bcId, userId: userId))
    }
}
