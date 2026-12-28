public import TikTok_Business_Types

extension TikTok.Business.Path.File {
    public struct Image: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.File {
    public var image: TikTok.Business.Path.File.Image { .init(contract: contract) }
}
