public import TikTok_Business_Types

extension TikTok.Business.Path.Tool {
    public struct Diagnosis: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool {
    public var diagnosis: TikTok.Business.Path.Tool.Diagnosis { .init(contract: contract) }
}
