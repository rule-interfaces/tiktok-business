public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Report: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var report: TikTok.Business.Path.Report { .init(contract: contract) }
}
