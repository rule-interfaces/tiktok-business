public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.SmartPlus {
    public struct Ad: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.SmartPlus {
    public var ad: TikTok.Business.Path.SmartPlus.Ad { .init(contract: contract) }
}

extension TikTok.Business.Path.SmartPlus.Ad {
    public func appeal(
        advertiserId: String,
        smartPlusAdId: String,
        appealReason: String? = nil,
        attachmentList: [String]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Reply.Appeal {
        try await self.contract.smartPlus.ad.appeal(
            TikTokBusinessContracts3.SmartPlus.Ad.Request.Appeal(advertiserId: advertiserId, smartPlusAdId: smartPlusAdId, appealReason: appealReason, attachmentList: attachmentList)
        )
    }

    public func create(
        adName: String,
        adgroupId: String,
        advertiserId: String,
        adConfiguration: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdConfiguration? = nil,
        adTextList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AdTextList]? = nil,
        autoMessageList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.AutoMessageList]? = nil,
        callToActionList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CallToActionList]? = nil,
        creativeList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.CreativeList]? = nil,
        deeplinkList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.DeeplinkList]? = nil,
        interactiveAddOnList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.InteractiveAddOnList]? = nil,
        landingPageUrlList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.LandingPageUrlList]? = nil,
        operationStatus: TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.OperationStatus? = nil,
        pageList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Create.PageList]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Reply.Create {
        try await self.contract.smartPlus.ad.create(
            TikTokBusinessContracts3.SmartPlus.Ad.Request.Create(
                adName: adName,
                adgroupId: adgroupId,
                advertiserId: advertiserId,
                adConfiguration: adConfiguration,
                adTextList: adTextList,
                autoMessageList: autoMessageList,
                callToActionList: callToActionList,
                creativeList: creativeList,
                deeplinkList: deeplinkList,
                interactiveAddOnList: interactiveAddOnList,
                landingPageUrlList: landingPageUrlList,
                operationStatus: operationStatus,
                pageList: pageList
            )
        )
    }

    public func get(
        advertiserId: String,
        filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        fields: JSON.Text<[String]>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Reply.Get {
        try await self.contract.smartPlus.ad.get(
            TikTokBusinessContracts3.SmartPlus.Ad.Request.GetQuery(advertiserId: advertiserId, filtering: filtering, page: page, pageSize: pageSize, fields: fields)
        )
    }

    public func reviewInfo(
        advertiserId: String,
        smartPlusAdIds: JSON.Text<[String]>,
        extraInfoSetting: JSON.Text<TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery.ExtraInfoSetting>? = nil,
        lang: String? = nil,
        contextInfo: JSON.Text<TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery.ContextInfo>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Reply.ReviewInfo {
        try await self.contract.smartPlus.ad.reviewInfo(
            TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery(
                advertiserId: advertiserId,
                smartPlusAdIds: smartPlusAdIds,
                extraInfoSetting: extraInfoSetting,
                lang: lang,
                contextInfo: contextInfo
            )
        )
    }

    public func update(
        advertiserId: String,
        smartPlusAdId: String,
        adConfiguration: TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdConfiguration? = nil,
        adName: String? = nil,
        adTextList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.AdTextList]? = nil,
        callToActionList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CallToActionList]? = nil,
        creativeList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.CreativeList]? = nil,
        deeplinkList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.DeeplinkList]? = nil,
        interactiveAddOnList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.InteractiveAddOnList]? = nil,
        landingPageUrlList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.LandingPageUrlList]? = nil,
        pageList: [TikTokBusinessContracts3.SmartPlus.Ad.Request.Update.PageList]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Ad.Reply.Update {
        try await self.contract.smartPlus.ad.update(
            TikTokBusinessContracts3.SmartPlus.Ad.Request.Update(
                advertiserId: advertiserId,
                smartPlusAdId: smartPlusAdId,
                adConfiguration: adConfiguration,
                adName: adName,
                adTextList: adTextList,
                callToActionList: callToActionList,
                creativeList: creativeList,
                deeplinkList: deeplinkList,
                interactiveAddOnList: interactiveAddOnList,
                landingPageUrlList: landingPageUrlList,
                pageList: pageList
            )
        )
    }
}
