public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Tool.BrandSafety.Partner {
    public struct Authorize: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool.BrandSafety.Partner {
    public var authorize: TikTok.Business.Path.Tool.BrandSafety.Partner.Authorize { .init(contract: contract) }
}

extension TikTok.Business.Path.Tool.BrandSafety.Partner.Authorize {
    public func status(advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Reply.Status {
        try await self.contract.tool.brandSafety.partner.authorize.status(TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Request.StatusQuery(advertiserId: advertiserId))
    }
}
