public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc.Invoice {
    public struct Unpaid: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc.Invoice {
    public var unpaid: TikTok.Business.Path.Bc.Invoice.Unpaid { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Invoice.Unpaid {
    public func get(bcId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Invoice.Unpaid.Reply.Get {
        try await self.contract.bc.invoice.unpaid.get(TikTokBusinessContracts1.Bc.Invoice.Unpaid.Request.GetQuery(bcId: bcId))
    }
}
