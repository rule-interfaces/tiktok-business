public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Advertiser {
    public struct Transaction: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Advertiser {
    public var transaction: TikTok.Business.Path.Advertiser.Transaction { .init(contract: contract) }
}

extension TikTok.Business.Path.Advertiser.Transaction {
    public func get(
        bcId: Int64,
        filtering: JSON.Text<JSON>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Advertiser.Transaction.Reply.Get {
        try await self.contract.advertiser.transaction.get(TikTokBusinessContracts1.Advertiser.Transaction.Request.GetQuery(bcId: bcId, filtering: filtering, page: page, pageSize: pageSize))
    }
}
