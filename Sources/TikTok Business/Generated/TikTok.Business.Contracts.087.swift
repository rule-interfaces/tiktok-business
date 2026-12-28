public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Dmp {
    public struct CustomAudience: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Dmp {
    public var customAudience: TikTok.Business.Path.Dmp.CustomAudience { .init(contract: contract) }
}

extension TikTok.Business.Path.Dmp.CustomAudience {
    public func create(
        advertiserId: String,
        calculateType: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create.CalculateType,
        customAudienceName: String,
        filePaths: [String],
        audienceEnhancement: Bool? = nil,
        audienceSubType: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create.AudienceSubType? = nil,
        retentionInDays: Int32? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Create {
        try await self.contract.dmp.customAudience.create(
            TikTokBusinessContracts2.Dmp.CustomAudience.Request.Create(
                advertiserId: advertiserId,
                calculateType: calculateType,
                customAudienceName: customAudienceName,
                filePaths: filePaths,
                audienceEnhancement: audienceEnhancement,
                audienceSubType: audienceSubType,
                retentionInDays: retentionInDays
            )
        )
    }

    public func delete(advertiserId: String, customAudienceIds: [String]) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Delete {
        try await self.contract.dmp.customAudience.delete(TikTokBusinessContracts2.Dmp.CustomAudience.Request.Delete(advertiserId: advertiserId, customAudienceIds: customAudienceIds))
    }

    public func get(
        advertiserId: String,
        customAudienceIds: JSON.Text<[String]>,
        historySize: Int32? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Get {
        try await self.contract.dmp.customAudience.get(
            TikTokBusinessContracts2.Dmp.CustomAudience.Request.GetQuery(advertiserId: advertiserId, customAudienceIds: customAudienceIds, historySize: historySize)
        )
    }

    public func list(
        advertiserId: String,
        customAudienceIds: JSON.Text<[String]>? = nil,
        page: Int32? = nil,
        pageSize: Int32? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Reply.List {
        try await self.contract.dmp.customAudience.list(
            TikTokBusinessContracts2.Dmp.CustomAudience.Request.ListQuery(advertiserId: advertiserId, customAudienceIds: customAudienceIds, page: page, pageSize: pageSize)
        )
    }

    public func update(
        advertiserId: String,
        customAudienceId: String,
        action: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update.Action? = nil,
        audienceEnhancement: Bool? = nil,
        audienceSubType: String? = nil,
        contextInfo: TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update.ContextInfo? = nil,
        customAudienceName: String? = nil,
        filePaths: [String]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Reply.Update {
        try await self.contract.dmp.customAudience.update(
            TikTokBusinessContracts2.Dmp.CustomAudience.Request.Update(
                advertiserId: advertiserId,
                customAudienceId: customAudienceId,
                action: action,
                audienceEnhancement: audienceEnhancement,
                audienceSubType: audienceSubType,
                contextInfo: contextInfo,
                customAudienceName: customAudienceName,
                filePaths: filePaths
            )
        )
    }
}
