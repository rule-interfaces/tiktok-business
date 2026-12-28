public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Dmp.CustomAudience {
    public struct Share: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Dmp.CustomAudience {
    public var share: TikTok.Business.Path.Dmp.CustomAudience.Share { .init(contract: contract) }
}

extension TikTok.Business.Path.Dmp.CustomAudience.Share {
    public func callAsFunction(
        advertiserId: String,
        customAudienceIds: [String],
        sharedAdvertiserIds: [String],
        contextInfo: TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.CallAsFunction.ContextInfo? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.CallAsFunction {
        try await self.contract.dmp.customAudience.share(
            TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.CallAsFunction(
                advertiserId: advertiserId,
                customAudienceIds: customAudienceIds,
                sharedAdvertiserIds: sharedAdvertiserIds,
                contextInfo: contextInfo
            )
        )
    }

    public func cancel(
        advertiserId: String,
        customAudienceId: String,
        sharedAdvertiserId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Cancel {
        try await self.contract.dmp.customAudience.share.cancel(
            TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.Cancel(advertiserId: advertiserId, customAudienceId: customAudienceId, sharedAdvertiserId: sharedAdvertiserId)
        )
    }

    public func log(advertiserId: String, customAudienceId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.Share.Reply.Log {
        try await self.contract.dmp.customAudience.share.log(TikTokBusinessContracts2.Dmp.CustomAudience.Share.RequestValues.LogQuery(advertiserId: advertiserId, customAudienceId: customAudienceId))
    }
}
