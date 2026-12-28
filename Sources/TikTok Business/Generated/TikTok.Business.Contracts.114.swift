public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct SmartPlus: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var smartPlus: TikTok.Business.Path.SmartPlus { .init(contract: contract) }
}
