public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct Account: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var account: TikTok.Business.Path.Bc.Account { .init(contract: contract) }
}
