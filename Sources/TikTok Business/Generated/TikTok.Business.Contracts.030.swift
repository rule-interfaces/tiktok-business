public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc.Pixel {
    public struct Link: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc.Pixel {
    public var link: TikTok.Business.Path.Bc.Pixel.Link { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Pixel.Link {
    public func get(bcId: String, pixelCode: String, page: Int64? = nil, pageSize: Int64? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Get {
        try await self.contract.bc.pixel.link.get(TikTokBusinessContracts1.Bc.Pixel.Link.Request.GetQuery(bcId: bcId, pixelCode: pixelCode, page: page, pageSize: pageSize))
    }

    public func update(
        advertiserIds: [String],
        bcId: String,
        pixelCode: String,
        relationStatus: TikTokBusinessContracts1.Bc.Pixel.Link.Request.Update.RelationStatus
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Pixel.Link.Reply.Update {
        try await self.contract.bc.pixel.link.update(
            TikTokBusinessContracts1.Bc.Pixel.Link.Request.Update(advertiserIds: advertiserIds, bcId: bcId, pixelCode: pixelCode, relationStatus: relationStatus)
        )
    }
}
