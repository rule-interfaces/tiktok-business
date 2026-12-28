public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.GmvMax {
    public struct Video: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.GmvMax {
    public var video: TikTok.Business.Path.GmvMax.Video { .init(contract: contract) }
}

extension TikTok.Business.Path.GmvMax.Video {
    public func get(
        advertiserId: String,
        storeId: String,
        storeAuthorizedBcId: String,
        spuIdList: JSON.Text<[String]>? = nil,
        identityList: JSON.Text<[TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.IdentityList]>? = nil,
        needAuthCodeVideo: Bool? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        customPostsEligible: Bool? = nil,
        sortField: TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.SortField? = nil,
        sortType: TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery.SortType? = nil,
        keyword: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Video.Reply.Get {
        try await self.contract.gmvMax.video.get(
            TikTokBusinessContracts2.GmvMax.Video.Request.GetQuery(
                advertiserId: advertiserId,
                storeId: storeId,
                storeAuthorizedBcId: storeAuthorizedBcId,
                spuIdList: spuIdList,
                identityList: identityList,
                needAuthCodeVideo: needAuthCodeVideo,
                page: page,
                pageSize: pageSize,
                customPostsEligible: customPostsEligible,
                sortField: sortField,
                sortType: sortType,
                keyword: keyword
            )
        )
    }
}
