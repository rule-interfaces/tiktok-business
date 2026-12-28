public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc.Asset {
    public struct Member: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc.Asset {
    public var member: TikTok.Business.Path.Bc.Asset.Member { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Asset.Member {
    public func get(
        bcId: String,
        assetType: TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery.AssetType,
        assetId: String,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Asset.Member.Reply.Get {
        try await self.contract.bc.asset.member.get(
            TikTokBusinessContracts1.Bc.Asset.Member.Request.GetQuery(bcId: bcId, assetType: assetType, assetId: assetId, filtering: filtering, page: page, pageSize: pageSize)
        )
    }
}
