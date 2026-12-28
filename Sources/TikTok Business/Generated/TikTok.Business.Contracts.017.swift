public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc.Asset {
    public struct Admin: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc.Asset {
    public var admin: TikTok.Business.Path.Bc.Asset.Admin { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Asset.Admin {
    public func delete(
        assetIds: [String],
        assetType: TikTokBusinessContracts1.Bc.Asset.Admin.Request.Delete.AssetType,
        bcId: String,
        childBcId: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Delete {
        try await self.contract.bc.asset.admin.delete(TikTokBusinessContracts1.Bc.Asset.Admin.Request.Delete(assetIds: assetIds, assetType: assetType, bcId: bcId, childBcId: childBcId))
    }

    public func get(
        bcId: String,
        assetType: TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.AssetType,
        childBcId: String? = nil,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Admin.Reply.Get {
        try await self.contract.bc.asset.admin.get(
            TikTokBusinessContracts1.Bc.Asset.Admin.Request.GetQuery(bcId: bcId, assetType: assetType, childBcId: childBcId, filtering: filtering, page: page, pageSize: pageSize)
        )
    }
}
