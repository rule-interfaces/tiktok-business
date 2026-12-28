public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Dmp.CustomAudience {
    public struct Lookalike: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Dmp.CustomAudience {
    public var lookalike: TikTok.Business.Path.Dmp.CustomAudience.Lookalike { .init(contract: contract) }
}

extension TikTok.Business.Path.Dmp.CustomAudience.Lookalike {
    public func create(
        advertiserId: String,
        customAudienceName: String,
        lookalikeSpec: TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create.LookalikeSpec
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Create {
        try await self.contract.dmp.customAudience.lookalike.create(
            TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Create(advertiserId: advertiserId, customAudienceName: customAudienceName, lookalikeSpec: lookalikeSpec)
        )
    }

    public func update(advertiserId: String, customAudienceIds: [String]) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Reply.Update {
        try await self.contract.dmp.customAudience.lookalike.update(
            TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Request.Update(advertiserId: advertiserId, customAudienceIds: customAudienceIds)
        )
    }
}
