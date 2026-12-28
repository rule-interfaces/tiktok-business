public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc.Partner {
    public struct Asset: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc.Partner {
    public var asset: TikTok.Business.Path.Bc.Partner.Asset { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Partner.Asset {
    public func delete(
        assetIds: [String],
        assetType: TikTokBusinessContracts1.Bc.Partner.Asset.Request.Delete.AssetType,
        bcId: String,
        partnerId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Delete {
        try await self.contract.bc.partner.asset.delete(TikTokBusinessContracts1.Bc.Partner.Asset.Request.Delete(assetIds: assetIds, assetType: assetType, bcId: bcId, partnerId: partnerId))
    }

    public func get(
        bcId: String,
        partnerId: String,
        assetType: TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.AssetType,
        shareType: TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.ShareType,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Partner.Asset.Reply.Get {
        try await self.contract.bc.partner.asset.get(
            TikTokBusinessContracts1.Bc.Partner.Asset.Request.GetQuery(
                bcId: bcId,
                partnerId: partnerId,
                assetType: assetType,
                shareType: shareType,
                filtering: filtering,
                page: page,
                pageSize: pageSize
            )
        )
    }
}
