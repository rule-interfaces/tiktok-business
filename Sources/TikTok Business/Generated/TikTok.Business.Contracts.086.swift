public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Dmp: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var dmp: TikTok.Business.Path.Dmp { .init(contract: contract) }
}
