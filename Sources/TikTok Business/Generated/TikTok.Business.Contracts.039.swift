public import TikTok_Business_Types

extension TikTok.Business.Path.File {
    public struct Video: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.File {
    public var video: TikTok.Business.Path.File.Video { .init(contract: contract) }
}
