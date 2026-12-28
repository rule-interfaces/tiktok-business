public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Tool {
    public struct Targeting: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool {
    public var targeting: TikTok.Business.Path.Tool.Targeting { .init(contract: contract) }
}

extension TikTok.Business.Path.Tool.Targeting {
    public func info(
        advertiserId: String,
        targetingIds: [String],
        brandSafetyPartner: TikTokBusinessContracts1.Tool.Targeting.Request.Info.BrandSafetyPartner? = nil,
        brandSafetyType: TikTokBusinessContracts1.Tool.Targeting.Request.Info.BrandSafetyType? = nil,
        objectiveType: TikTokBusinessContracts1.Tool.Targeting.Request.Info.ObjectiveType? = nil,
        operatingSystem: TikTokBusinessContracts1.Tool.Targeting.Request.Info.OperatingSystem? = nil,
        placements: [TikTokBusinessContracts1.Tool.Targeting.Request.Info.Placements]? = nil,
        promotionType: TikTokBusinessContracts1.Tool.Targeting.Request.Info.PromotionType? = nil,
        scene: TikTokBusinessContracts1.Tool.Targeting.Request.Info.Scene? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Targeting.Reply.Info {
        try await self.contract.tool.targeting.info(
            TikTokBusinessContracts1.Tool.Targeting.Request.Info(
                advertiserId: advertiserId,
                targetingIds: targetingIds,
                brandSafetyPartner: brandSafetyPartner,
                brandSafetyType: brandSafetyType,
                objectiveType: objectiveType,
                operatingSystem: operatingSystem,
                placements: placements,
                promotionType: promotionType,
                scene: scene
            )
        )
    }

    public func list(advertiserId: String, locationIds: JSON.Text<[String]>) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Targeting.Reply.List {
        try await self.contract.tool.targeting.list(TikTokBusinessContracts1.Tool.Targeting.Request.ListQuery(advertiserId: advertiserId, locationIds: locationIds))
    }

    public func search(
        advertiserId: String,
        keywords: [String],
        objectiveType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.ObjectiveType,
        placements: [TikTokBusinessContracts1.Tool.Targeting.Request.Search.Placements],
        searchType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.SearchType,
        brandSafetyPartner: TikTokBusinessContracts1.Tool.Targeting.Request.Search.BrandSafetyPartner? = nil,
        brandSafetyType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.BrandSafetyType? = nil,
        geoTypes: [TikTokBusinessContracts1.Tool.Targeting.Request.Search.GeoTypes]? = nil,
        operatingSystem: TikTokBusinessContracts1.Tool.Targeting.Request.Search.OperatingSystem? = nil,
        promotionType: TikTokBusinessContracts1.Tool.Targeting.Request.Search.PromotionType? = nil,
        regionCodes: [String]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Targeting.Reply.Search {
        try await self.contract.tool.targeting.search(
            TikTokBusinessContracts1.Tool.Targeting.Request.Search(
                advertiserId: advertiserId,
                keywords: keywords,
                objectiveType: objectiveType,
                placements: placements,
                searchType: searchType,
                brandSafetyPartner: brandSafetyPartner,
                brandSafetyType: brandSafetyType,
                geoTypes: geoTypes,
                operatingSystem: operatingSystem,
                promotionType: promotionType,
                regionCodes: regionCodes
            )
        )
    }
}
