public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Creative: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var creative: TikTok.Business.Path.Creative { .init(contract: contract) }
}
