public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.SmartPlus {
    public struct Material: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.SmartPlus {
    public var material: TikTok.Business.Path.SmartPlus.Material { .init(contract: contract) }
}

extension TikTok.Business.Path.SmartPlus.Material {
    public func reviewInfo(
        advertiserId: String,
        adMaterialIds: JSON.Text<[String]>,
        extraInfoSetting: JSON.Text<TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery.ExtraInfoSetting>? = nil,
        lang: String? = nil,
        contextInfo: JSON.Text<TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery.ContextInfo>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.Material.Reply.ReviewInfo {
        try await self.contract.smartPlus.material.reviewInfo(
            TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery(
                advertiserId: advertiserId,
                adMaterialIds: adMaterialIds,
                extraInfoSetting: extraInfoSetting,
                lang: lang,
                contextInfo: contextInfo
            )
        )
    }
}
