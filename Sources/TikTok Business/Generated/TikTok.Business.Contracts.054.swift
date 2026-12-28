public import TikTok_Business_Types

extension TikTok.Business.Path.Tool.BrandSafety {
    public struct Partner: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool.BrandSafety {
    public var partner: TikTok.Business.Path.Tool.BrandSafety.Partner { .init(contract: contract) }
}
