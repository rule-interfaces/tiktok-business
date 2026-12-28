public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Tool: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var tool: TikTok.Business.Path.Tool { .init(contract: contract) }
}

extension TikTok.Business.Path.Tool {
    public func deviceModel(advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.DeviceModel {
        try await self.contract.tool.deviceModel(TikTokBusinessContracts1.Tool.Request.DeviceModelQuery(advertiserId: advertiserId))
    }

    public func interestCategory(
        advertiserId: String,
        version: Int64? = nil,
        placements: JSON.Text<[String]>? = nil,
        specialIndustries: JSON.Text<[TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery.SpecialIndustries]>? = nil,
        language: TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery.Language? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.InterestCategory {
        try await self.contract.tool.interestCategory(
            TikTokBusinessContracts1.Tool.Request.InterestCategoryQuery(advertiserId: advertiserId, version: version, placements: placements, specialIndustries: specialIndustries, language: language)
        )
    }

    public func language(advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.Language {
        try await self.contract.tool.language(TikTokBusinessContracts1.Tool.Request.LanguageQuery(advertiserId: advertiserId))
    }

    public func region(
        advertiserId: String,
        placements: JSON.Text<[String]>,
        objectiveType: String,
        promotionTargetType: TikTokBusinessContracts1.Tool.Request.RegionQuery.PromotionTargetType? = nil,
        operatingSystem: TikTokBusinessContracts1.Tool.Request.RegionQuery.OperatingSystem? = nil,
        brandSafetyType: String? = nil,
        brandSafetyPartner: TikTokBusinessContracts1.Tool.Request.RegionQuery.BrandSafetyPartner? = nil,
        levelRange: TikTokBusinessContracts1.Tool.Request.RegionQuery.LevelRange? = nil,
        rfCampaignType: TikTokBusinessContracts1.Tool.Request.RegionQuery.RfCampaignType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.Region {
        try await self.contract.tool.region(
            TikTokBusinessContracts1.Tool.Request.RegionQuery(
                advertiserId: advertiserId,
                placements: placements,
                objectiveType: objectiveType,
                promotionTargetType: promotionTargetType,
                operatingSystem: operatingSystem,
                brandSafetyType: brandSafetyType,
                brandSafetyPartner: brandSafetyPartner,
                levelRange: levelRange,
                rfCampaignType: rfCampaignType
            )
        )
    }

    public func actionCategory(
        advertiserId: String,
        specialIndustries: JSON.Text<[TikTokBusinessContracts1.Tool.Request.ActionCategoryQuery.SpecialIndustries]>? = nil,
        language: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.ActionCategory {
        try await self.contract.tool.actionCategory(TikTokBusinessContracts1.Tool.Request.ActionCategoryQuery(advertiserId: advertiserId, specialIndustries: specialIndustries, language: language))
    }

    public func carrier(advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.Carrier {
        try await self.contract.tool.carrier(TikTokBusinessContracts1.Tool.Request.CarrierQuery(advertiserId: advertiserId))
    }

    public func openUrl(advertiserId: String, url: String, urlType: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.OpenUrl {
        try await self.contract.tool.openUrl(TikTokBusinessContracts1.Tool.Request.OpenUrlQuery(advertiserId: advertiserId, url: url, urlType: urlType))
    }

    public func osVersion(
        advertiserId: String,
        osType: TikTokBusinessContracts1.Tool.Request.OsVersionQuery.OsType
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.OsVersion {
        try await self.contract.tool.osVersion(TikTokBusinessContracts1.Tool.Request.OsVersionQuery(advertiserId: advertiserId, osType: osType))
    }

    public func phoneRegionCode(advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.PhoneRegionCode {
        try await self.contract.tool.phoneRegionCode(TikTokBusinessContracts1.Tool.Request.PhoneRegionCodeQuery(advertiserId: advertiserId))
    }

    public func timezone(advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.Timezone {
        try await self.contract.tool.timezone(TikTokBusinessContracts1.Tool.Request.TimezoneQuery(advertiserId: advertiserId))
    }

    public func urlValidate(advertiserId: String, url: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.UrlValidate {
        try await self.contract.tool.urlValidate(TikTokBusinessContracts1.Tool.Request.UrlValidateQuery(advertiserId: advertiserId, url: url))
    }

    public func vboStatus(
        advertiserId: String,
        objectiveType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.ObjectiveType,
        promotionType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.PromotionType,
        placements: JSON.Text<[TikTokBusinessContracts1.Tool.Request.VboStatusQuery.Placements]>,
        pixelId: String? = nil,
        appId: String? = nil,
        optimizationEvent: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.OptimizationEvent? = nil,
        ios14QuotaType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.Ios14QuotaType? = nil,
        appPromotionType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.AppPromotionType? = nil,
        storeId: String? = nil,
        campaignAppProfilePageState: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.CampaignAppProfilePageState? = nil,
        isSmartPerformanceCampaign: Bool? = nil,
        budgetOptimizeOn: Bool? = nil,
        campaignType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.CampaignType? = nil,
        isAdvancedDedicatedCampaign: Bool? = nil,
        disableSkanCampaign: Bool? = nil,
        bidAlignType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.BidAlignType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Reply.VboStatus {
        try await self.contract.tool.vboStatus(
            TikTokBusinessContracts1.Tool.Request.VboStatusQuery(
                advertiserId: advertiserId,
                objectiveType: objectiveType,
                promotionType: promotionType,
                placements: placements,
                pixelId: pixelId,
                appId: appId,
                optimizationEvent: optimizationEvent,
                ios14QuotaType: ios14QuotaType,
                appPromotionType: appPromotionType,
                storeId: storeId,
                campaignAppProfilePageState: campaignAppProfilePageState,
                isSmartPerformanceCampaign: isSmartPerformanceCampaign,
                budgetOptimizeOn: budgetOptimizeOn,
                campaignType: campaignType,
                isAdvancedDedicatedCampaign: isAdvancedDedicatedCampaign,
                disableSkanCampaign: disableSkanCampaign,
                bidAlignType: bidAlignType
            )
        )
    }
}
