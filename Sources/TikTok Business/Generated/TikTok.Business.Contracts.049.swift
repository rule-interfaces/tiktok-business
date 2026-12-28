public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Tool.Diagnosis {
    public struct Search: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Tool.Diagnosis {
    public var search: TikTok.Business.Path.Tool.Diagnosis.Search { .init(contract: contract) }
}

extension TikTok.Business.Path.Tool.Diagnosis.Search {
    public func health(
        advertiserId: String,
        adgroupId: String? = nil,
        adIds: JSON.Text<[String]>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Tool.Diagnosis.Search.Reply.Health {
        try await self.contract.tool.diagnosis.search.health(TikTokBusinessContracts1.Tool.Diagnosis.Search.Request.HealthQuery(advertiserId: advertiserId, adgroupId: adgroupId, adIds: adIds))
    }
}
