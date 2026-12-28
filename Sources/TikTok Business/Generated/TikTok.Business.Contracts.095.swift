public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.GmvMax {
    public struct Bid: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.GmvMax {
    public var bid: TikTok.Business.Path.GmvMax.Bid { .init(contract: contract) }
}

extension TikTok.Business.Path.GmvMax.Bid {
    public func recommend(
        advertiserId: String,
        storeId: String,
        shoppingAdsType: TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery.ShoppingAdsType,
        itemGroupIds: JSON.Text<[String]>? = nil,
        identityId: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Bid.Reply.Recommend {
        try await self.contract.gmvMax.bid.recommend(
            TikTokBusinessContracts2.GmvMax.Bid.Request.RecommendQuery(
                advertiserId: advertiserId,
                storeId: storeId,
                shoppingAdsType: shoppingAdsType,
                itemGroupIds: itemGroupIds,
                identityId: identityId
            )
        )
    }
}
