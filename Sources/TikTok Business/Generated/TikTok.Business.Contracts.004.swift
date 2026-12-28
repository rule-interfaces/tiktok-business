public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Ad {
    public struct Aco: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Ad {
    public var aco: TikTok.Business.Path.Ad.Aco { .init(contract: contract) }
}

extension TikTok.Business.Path.Ad.Aco {
    public func create(
        advertiserId: String,
        adgroupId: String? = nil,
        avatarIconList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.AvatarIconList]? = nil,
        callToActionList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.CallToActionList]? = nil,
        cardList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.CardList]? = nil,
        commonMaterial: TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial? = nil,
        deeplinkList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.DeeplinkList]? = nil,
        displayNameList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.DisplayNameList]? = nil,
        landingPageUrls: [TikTokBusinessContracts1.Ad.Aco.Request.Create.LandingPageUrls]? = nil,
        mediaInfoList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList]? = nil,
        pageList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.PageList]? = nil,
        titleList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.TitleList]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Aco.Reply.Create {
        try await self.contract.ad.aco.create(
            TikTokBusinessContracts1.Ad.Aco.Request.Create(
                advertiserId: advertiserId,
                adgroupId: adgroupId,
                avatarIconList: avatarIconList,
                callToActionList: callToActionList,
                cardList: cardList,
                commonMaterial: commonMaterial,
                deeplinkList: deeplinkList,
                displayNameList: displayNameList,
                landingPageUrls: landingPageUrls,
                mediaInfoList: mediaInfoList,
                pageList: pageList,
                titleList: titleList
            )
        )
    }

    public func get(
        advertiserId: String,
        adgroupIds: JSON.Text<[String]>,
        excludeFieldTypesInResponse: JSON.Text<[String]>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Aco.Reply.Get {
        try await self.contract.ad.aco.get(
            TikTokBusinessContracts1.Ad.Aco.Request.GetQuery(advertiserId: advertiserId, adgroupIds: adgroupIds, excludeFieldTypesInResponse: excludeFieldTypesInResponse)
        )
    }

    public func update(
        advertiserId: String,
        adgroupId: String? = nil,
        avatarIconList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.AvatarIconList]? = nil,
        callToActionList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.CallToActionList]? = nil,
        cardList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.CardList]? = nil,
        commonMaterial: TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial? = nil,
        deeplinkList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.DeeplinkList]? = nil,
        displayNameList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.DisplayNameList]? = nil,
        landingPageUrls: [TikTokBusinessContracts1.Ad.Aco.Request.Update.LandingPageUrls]? = nil,
        mediaInfoList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList]? = nil,
        pageList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.PageList]? = nil,
        titleList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.TitleList]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Aco.Reply.Update {
        try await self.contract.ad.aco.update(
            TikTokBusinessContracts1.Ad.Aco.Request.Update(
                advertiserId: advertiserId,
                adgroupId: adgroupId,
                avatarIconList: avatarIconList,
                callToActionList: callToActionList,
                cardList: cardList,
                commonMaterial: commonMaterial,
                deeplinkList: deeplinkList,
                displayNameList: displayNameList,
                landingPageUrls: landingPageUrls,
                mediaInfoList: mediaInfoList,
                pageList: pageList,
                titleList: titleList
            )
        )
    }
}
