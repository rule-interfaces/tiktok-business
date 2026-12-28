public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Dmp.CustomAudience {
    public struct Rule: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Dmp.CustomAudience {
    public var rule: TikTok.Business.Path.Dmp.CustomAudience.Rule { .init(contract: contract) }
}

extension TikTok.Business.Path.Dmp.CustomAudience.Rule {
    public func create(
        advertiserId: String,
        audienceType: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.AudienceType,
        customAudienceName: String,
        ruleSpec: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.RuleSpec,
        audienceEnhancement: Bool? = nil,
        audienceSubType: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.AudienceSubType? = nil,
        identityAuthorizedBcId: String? = nil,
        identityId: String? = nil,
        identityType: TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create.IdentityType? = nil,
        isAutoRefresh: Bool? = nil,
        retentionInDays: Int32? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Reply.Create {
        try await self.contract.dmp.customAudience.rule.create(
            TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Request.Create(
                advertiserId: advertiserId,
                audienceType: audienceType,
                customAudienceName: customAudienceName,
                ruleSpec: ruleSpec,
                audienceEnhancement: audienceEnhancement,
                audienceSubType: audienceSubType,
                identityAuthorizedBcId: identityAuthorizedBcId,
                identityId: identityId,
                identityType: identityType,
                isAutoRefresh: isAutoRefresh,
                retentionInDays: retentionInDays
            )
        )
    }
}
