public import TikTok_Business_Types

extension TikTok.Business.Path.Tool {
    public struct BrandSafety: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool {
    public var brandSafety: TikTok.Business.Path.Tool.BrandSafety { .init(contract: contract) }
}
