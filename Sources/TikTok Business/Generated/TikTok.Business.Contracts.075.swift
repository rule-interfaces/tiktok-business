public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Catalog {
    public struct Video: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Catalog {
    public var video: TikTok.Business.Path.Catalog.Video { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog.Video {
    public func delete(bcId: String, catalogId: String, catalogVideoIds: [String]) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Video.Reply.Delete {
        try await self.contract.catalog.video.delete(TikTokBusinessContracts2.Catalog.Video.Request.Delete(bcId: bcId, catalogId: catalogId, catalogVideoIds: catalogVideoIds))
    }

    public func file(bcId: String, catalogId: String, fileUrl: String, advertiserIds: [String]? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Video.Reply.File {
        try await self.contract.catalog.video.file(TikTokBusinessContracts2.Catalog.Video.Request.File(bcId: bcId, catalogId: catalogId, fileUrl: fileUrl, advertiserIds: advertiserIds))
    }

    public func get(
        bcId: String,
        catalogId: String,
        catalogVideoIds: JSON.Text<[String]>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Video.Reply.Get {
        try await self.contract.catalog.video.get(
            TikTokBusinessContracts2.Catalog.Video.Request.GetQuery(bcId: bcId, catalogId: catalogId, catalogVideoIds: catalogVideoIds, page: page, pageSize: pageSize)
        )
    }
}
