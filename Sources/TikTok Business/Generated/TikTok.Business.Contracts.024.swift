public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct Invoice: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var invoice: TikTok.Business.Path.Bc.Invoice { .init(contract: contract) }
}
