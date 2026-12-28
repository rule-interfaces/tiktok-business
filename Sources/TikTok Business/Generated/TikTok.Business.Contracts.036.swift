public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct File: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var file: TikTok.Business.Path.File { .init(contract: contract) }
}
