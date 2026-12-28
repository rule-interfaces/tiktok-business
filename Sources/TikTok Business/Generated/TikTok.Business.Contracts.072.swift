public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Catalog {
    public struct Product: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Catalog {
    public var product: TikTok.Business.Path.Catalog.Product { .init(contract: contract) }
}

extension TikTok.Business.Path.Catalog.Product {
    public func delete(
        bcId: String,
        catalogId: String,
        destinationIds: [String]? = nil,
        feedId: String? = nil,
        flightIds: [String]? = nil,
        hotelIds: [String]? = nil,
        mediaTitleIds: [String]? = nil,
        skuIds: [String]? = nil,
        vehicleIds: [String]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.ProductValue.Reply.Delete {
        try await self.contract.catalog.productValue.delete(
            TikTokBusinessContracts2.Catalog.ProductValue.Request.Delete(
                bcId: bcId,
                catalogId: catalogId,
                destinationIds: destinationIds,
                feedId: feedId,
                flightIds: flightIds,
                hotelIds: hotelIds,
                mediaTitleIds: mediaTitleIds,
                skuIds: skuIds,
                vehicleIds: vehicleIds
            )
        )
    }

    public func file(
        bcId: String,
        catalogId: String,
        fileUrl: String,
        feedId: Int64? = nil,
        updateMode: TikTokBusinessContracts2.Catalog.ProductValue.Request.File.UpdateMode? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.ProductValue.Reply.File {
        try await self.contract.catalog.productValue.file(
            TikTokBusinessContracts2.Catalog.ProductValue.Request.File(bcId: bcId, catalogId: catalogId, fileUrl: fileUrl, feedId: feedId, updateMode: updateMode)
        )
    }

    public func log(
        bcId: String,
        catalogId: String,
        feedLogId: String,
        advertiserId: String? = nil,
        language: String? = nil,
        contextInfo: JSON.Text<TikTokBusinessContracts2.Catalog.ProductValue.Request.LogQuery.ContextInfo>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.ProductValue.Reply.Log {
        try await self.contract.catalog.productValue.log(
            TikTokBusinessContracts2.Catalog.ProductValue.Request.LogQuery(
                bcId: bcId,
                catalogId: catalogId,
                feedLogId: feedLogId,
                advertiserId: advertiserId,
                language: language,
                contextInfo: contextInfo
            )
        )
    }
}
