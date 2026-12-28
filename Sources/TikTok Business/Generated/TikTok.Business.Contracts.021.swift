public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct Balance: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var balance: TikTok.Business.Path.Bc.Balance { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Balance {
    public func get(bcId: String, childBcId: String? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Balance.Reply.Get {
        try await self.contract.bc.balance.get(TikTokBusinessContracts1.Bc.Balance.Request.GetQuery(bcId: bcId, childBcId: childBcId))
    }
}
