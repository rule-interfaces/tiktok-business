public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Advertiser {
    public struct Balance: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Advertiser {
    public var balance: TikTok.Business.Path.Advertiser.Balance { .init(contract: contract) }
}

extension TikTok.Business.Path.Advertiser.Balance {
    public func get(
        bcId: String,
        childBcId: String? = nil,
        filtering: JSON.Text<JSON>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Advertiser.Balance.Reply.Get {
        try await self.contract.advertiser.balance.get(
            TikTokBusinessContracts1.Advertiser.Balance.Request.GetQuery(bcId: bcId, childBcId: childBcId, filtering: filtering, page: page, pageSize: pageSize)
        )
    }
}
