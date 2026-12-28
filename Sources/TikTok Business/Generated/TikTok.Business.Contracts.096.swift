public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.GmvMax {
    public struct CustomAnchorVideoList: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.GmvMax {
    public var customAnchorVideoList: TikTok.Business.Path.GmvMax.CustomAnchorVideoList { .init(contract: contract) }
}

extension TikTok.Business.Path.GmvMax.CustomAnchorVideoList {
    public func get(
        advertiserId: Int64,
        campaignCustomAnchorVideoId: Int64,
        customAnchorVideoList: JSON.Text<[TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList]>
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Reply.Get {
        try await self.contract.gmvMax.customAnchorVideoList.get(
            TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery(
                advertiserId: advertiserId,
                campaignCustomAnchorVideoId: campaignCustomAnchorVideoId,
                customAnchorVideoList: customAnchorVideoList
            )
        )
    }
}
