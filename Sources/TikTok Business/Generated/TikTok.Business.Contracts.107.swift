public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct PangleAudiencePackage: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var pangleAudiencePackage: TikTok.Business.Path.PangleAudiencePackage { .init(contract: contract) }
}

extension TikTok.Business.Path.PangleAudiencePackage {
    public func get(advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.PangleAudiencePackage.Reply.Get {
        try await self.contract.pangleAudiencePackage.get(TikTokBusinessContracts2.PangleAudiencePackage.Request.GetQuery(advertiserId: advertiserId))
    }
}
