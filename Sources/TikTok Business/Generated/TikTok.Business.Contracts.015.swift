public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc.Account {
    public struct Transaction: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc.Account {
    public var transaction: TikTok.Business.Path.Bc.Account.Transaction { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Account.Transaction {
    public func get(
        bcId: String? = nil,
        childBcId: String? = nil,
        transactionLevel: TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery.TransactionLevel? = nil,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Account.Transaction.Reply.Get {
        try await self.contract.bc.account.transaction.get(
            TikTokBusinessContracts1.Bc.Account.Transaction.Request.GetQuery(bcId: bcId, childBcId: childBcId, transactionLevel: transactionLevel, filtering: filtering, page: page, pageSize: pageSize)
        )
    }
}
