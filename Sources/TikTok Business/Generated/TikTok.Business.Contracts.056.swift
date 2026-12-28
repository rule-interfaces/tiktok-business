public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Tool {
    public struct ContextualTag: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool {
    public var contextualTag: TikTok.Business.Path.Tool.ContextualTag { .init(contract: contract) }
}

extension TikTok.Business.Path.Tool.ContextualTag {
    public func get(
        advertiserId: String,
        objectiveType: TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.ObjectiveType,
        regionCodes: JSON.Text<[String]>? = nil,
        brandSafetyType: TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.BrandSafetyType? = nil,
        rfCampaignType: TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery.RfCampaignType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.ContextualTag.Reply.Get {
        try await self.contract.tool.contextualTag.get(
            TikTokBusinessContracts1.Tool.ContextualTag.Request.GetQuery(
                advertiserId: advertiserId,
                objectiveType: objectiveType,
                regionCodes: regionCodes,
                brandSafetyType: brandSafetyType,
                rfCampaignType: rfCampaignType
            )
        )
    }

    public func info(advertiserId: String, contextualTagIds: JSON.Text<[String]>) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.ContextualTag.Reply.Info {
        try await self.contract.tool.contextualTag.info(TikTokBusinessContracts1.Tool.ContextualTag.Request.InfoQuery(advertiserId: advertiserId, contextualTagIds: contextualTagIds))
    }
}
