public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Ad: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var ad: TikTok.Business.Path.Ad { .init(contract: contract) }
}

extension TikTok.Business.Path.Ad {
    public func create(
        adgroupId: String,
        advertiserId: String,
        creatives: [TikTokBusinessContracts1.Ad.Request.Create.Creatives]
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Reply.Create {
        try await self.contract.ad.create(TikTokBusinessContracts1.Ad.Request.Create(adgroupId: adgroupId, advertiserId: advertiserId, creatives: creatives))
    }

    public func get(
        advertiserId: String,
        filtering: JSON.Text<TikTokBusinessContracts1.Ad.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        fields: JSON.Text<[String]>? = nil,
        excludeFieldTypesInResponse: JSON.Text<[String]>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Reply.Get {
        try await self.contract.ad.get(
            TikTokBusinessContracts1.Ad.Request.GetQuery(
                advertiserId: advertiserId,
                filtering: filtering,
                page: page,
                pageSize: pageSize,
                fields: fields,
                excludeFieldTypesInResponse: excludeFieldTypesInResponse
            )
        )
    }

    public func update(
        adgroupId: String,
        advertiserId: String,
        creatives: [TikTokBusinessContracts1.Ad.Request.Update.Creatives],
        patchUpdate: Bool? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Reply.Update {
        try await self.contract.ad.update(TikTokBusinessContracts1.Ad.Request.Update(adgroupId: adgroupId, advertiserId: advertiserId, creatives: creatives, patchUpdate: patchUpdate))
    }
}
