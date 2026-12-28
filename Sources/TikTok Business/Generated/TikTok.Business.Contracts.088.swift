public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Dmp.CustomAudience {
    public struct Apply: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Dmp.CustomAudience {
    public var apply: TikTok.Business.Path.Dmp.CustomAudience.Apply { .init(contract: contract) }
}

extension TikTok.Business.Path.Dmp.CustomAudience.Apply {
    public func callAsFunction(
        actionMode: TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction.ActionMode,
        adgroupIds: [String],
        advertiserId: String,
        customAudienceId: String,
        usageMode: TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction.UsageMode? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.CallAsFunction {
        try await self.contract.dmp.customAudience.apply(
            TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.CallAsFunction(
                actionMode: actionMode,
                adgroupIds: adgroupIds,
                advertiserId: advertiserId,
                customAudienceId: customAudienceId,
                usageMode: usageMode
            )
        )
    }

    public func log(
        advertiserId: String,
        customAudienceIds: JSON.Text<[String]>,
        page: Int32? = nil,
        pageSize: Int32? = nil,
        timezone: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Reply.Log {
        try await self.contract.dmp.customAudience.apply.log(
            TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.LogQuery(
                advertiserId: advertiserId,
                customAudienceIds: customAudienceIds,
                page: page,
                pageSize: pageSize,
                timezone: timezone
            )
        )
    }
}
