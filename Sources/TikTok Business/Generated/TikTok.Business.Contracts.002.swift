public import TikTok_Business_Types

extension TikTok.Business {
    public struct Path: Sendable {
        package let contract: TikTokBusinessContracts.API

        public init(_ api: TikTokBusinessContracts.API) { contract = api }
    }
}
