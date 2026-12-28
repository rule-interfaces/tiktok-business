public import Coder
public import Form_JSON
public import IETF_RFC_3339
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct Transaction: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var transaction: TikTok.Business.Path.Bc.Transaction { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Transaction {
    public func get(
        bcId: String,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery.Filtering>? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Transaction.Reply.Get {
        try await self.contract.bc.transaction.get(
            TikTokBusinessContracts1.Bc.Transaction.Request.GetQuery(bcId: bcId, filtering: filtering, startDate: startDate, endDate: endDate, page: page, pageSize: pageSize)
        )
    }
}
