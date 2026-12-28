public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct GmvMax: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var gmvMax: TikTok.Business.Path.GmvMax { .init(contract: contract) }
}
