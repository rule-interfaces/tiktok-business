public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Dmp {
    public struct SavedAudience: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Dmp {
    public var savedAudience: TikTok.Business.Path.Dmp.SavedAudience { .init(contract: contract) }
}

extension TikTok.Business.Path.Dmp.SavedAudience {
    public func create(
        advertiserId: String,
        locationIds: [String],
        savedAudienceName: String,
        actions: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Actions]? = nil,
        ageGroups: [String]? = nil,
        audienceIds: [String]? = nil,
        carrierIds: [String]? = nil,
        deviceModelIds: [String]? = nil,
        devicePriceRanges: [Int32]? = nil,
        excludedAudienceIds: [String]? = nil,
        gender: TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.Gender? = nil,
        interestCategoryIds: [String]? = nil,
        interestKeywordIds: [String]? = nil,
        languages: [String]? = nil,
        minAndroidVersion: String? = nil,
        minIosVersion: String? = nil,
        networkTypes: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.NetworkTypes]? = nil,
        operatingSystems: [TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create.OperatingSystems]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Create {
        try await self.contract.dmp.savedAudience.create(
            TikTokBusinessContracts2.Dmp.SavedAudience.Request.Create(
                advertiserId: advertiserId,
                locationIds: locationIds,
                savedAudienceName: savedAudienceName,
                actions: actions,
                ageGroups: ageGroups,
                audienceIds: audienceIds,
                carrierIds: carrierIds,
                deviceModelIds: deviceModelIds,
                devicePriceRanges: devicePriceRanges,
                excludedAudienceIds: excludedAudienceIds,
                gender: gender,
                interestCategoryIds: interestCategoryIds,
                interestKeywordIds: interestKeywordIds,
                languages: languages,
                minAndroidVersion: minAndroidVersion,
                minIosVersion: minIosVersion,
                networkTypes: networkTypes,
                operatingSystems: operatingSystems
            )
        )
    }

    public func delete(advertiserId: String, savedAudienceIds: [String]) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.SavedAudience.Reply.Delete {
        try await self.contract.dmp.savedAudience.delete(TikTokBusinessContracts2.Dmp.SavedAudience.Request.Delete(advertiserId: advertiserId, savedAudienceIds: savedAudienceIds))
    }

    public func list(
        advertiserId: String,
        savedAudienceIds: JSON.Text<[String]>? = nil,
        page: Int32? = nil,
        pageSize: Int32? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.SavedAudience.Reply.List {
        try await self.contract.dmp.savedAudience.list(
            TikTokBusinessContracts2.Dmp.SavedAudience.Request.ListQuery(advertiserId: advertiserId, savedAudienceIds: savedAudienceIds, page: page, pageSize: pageSize)
        )
    }
}
