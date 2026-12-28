public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Audience: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var audience: TikTok.Business.Path.Audience { .init(contract: contract) }
}
