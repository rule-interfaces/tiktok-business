public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Creative {
    public struct SmartText: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Creative {
    public var smartText: TikTok.Business.Path.Creative.SmartText { .init(contract: contract) }
}

extension TikTok.Business.Path.Creative.SmartText {
    public func generate(
        adgroupId: String,
        advertiserId: String,
        industryId: String? = nil,
        keywords: [String]? = nil,
        language: TikTokBusinessContracts2.Creative.SmartText.Request.Generate.Language? = nil,
        limit: Int64? = nil,
        paramType: TikTokBusinessContracts2.Creative.SmartText.Request.Generate.ParamType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.SmartText.Reply.Generate {
        try await self.contract.creative.smartText.generate(
            TikTokBusinessContracts2.Creative.SmartText.Request.Generate(
                adgroupId: adgroupId,
                advertiserId: advertiserId,
                industryId: industryId,
                keywords: keywords,
                language: language,
                limit: limit,
                paramType: paramType
            )
        )
    }
}
