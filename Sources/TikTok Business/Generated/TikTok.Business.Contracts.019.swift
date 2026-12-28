public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc.Asset {
    public struct Partner: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc.Asset {
    public var partner: TikTok.Business.Path.Bc.Asset.Partner { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Asset.Partner {
    public func get(
        bcId: String,
        assetType: TikTokBusinessContracts1.Bc.Asset.Partner.Request.GetQuery.AssetType,
        assetId: String,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.Asset.Partner.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Partner.Reply.Get {
        try await self.contract.bc.asset.partner.get(
            TikTokBusinessContracts1.Bc.Asset.Partner.Request.GetQuery(bcId: bcId, assetType: assetType, assetId: assetId, filtering: filtering, page: page, pageSize: pageSize)
        )
    }
}
