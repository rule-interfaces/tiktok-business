public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct Partner: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var partner: TikTok.Business.Path.Bc.Partner { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Partner {
    public func add(
        bcId: String,
        advertiserRole: TikTokBusinessContracts1.Bc.Partner.Request.Add.AdvertiserRole? = nil,
        assetIds: [String]? = nil,
        catalogRole: TikTokBusinessContracts1.Bc.Partner.Request.Add.CatalogRole? = nil,
        partnerId: String? = nil,
        sourceChildBcId: String? = nil,
        targetChildBcId: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Partner.Reply.Add {
        try await self.contract.bc.partner.add(
            TikTokBusinessContracts1.Bc.Partner.Request.Add(
                bcId: bcId,
                advertiserRole: advertiserRole,
                assetIds: assetIds,
                catalogRole: catalogRole,
                partnerId: partnerId,
                sourceChildBcId: sourceChildBcId,
                targetChildBcId: targetChildBcId
            )
        )
    }

    public func delete(bcId: String, partnerId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Partner.Reply.Delete {
        try await self.contract.bc.partner.delete(TikTokBusinessContracts1.Bc.Partner.Request.Delete(bcId: bcId, partnerId: partnerId))
    }

    public func get(
        bcId: String,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.Partner.Request.GetQuery.Filtering>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Partner.Reply.Get {
        try await self.contract.bc.partner.get(TikTokBusinessContracts1.Bc.Partner.Request.GetQuery(bcId: bcId, page: page, pageSize: pageSize, filtering: filtering))
    }
}
