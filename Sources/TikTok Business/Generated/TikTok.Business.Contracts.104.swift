public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Optimizer: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var optimizer: TikTok.Business.Path.Optimizer { .init(contract: contract) }
}
