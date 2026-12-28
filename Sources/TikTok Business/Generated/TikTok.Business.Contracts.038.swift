public import Form_JSON
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.File.Image {
    public struct Ad: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.File.Image {
    public var ad: TikTok.Business.Path.File.Image.Ad { .init(contract: contract) }
}

extension TikTok.Business.Path.File.Image.Ad {
    public func info(advertiserId: String, imageIds: JSON.Text<[String]>) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.File.Image.Ad.Reply.Info {
        try await self.contract.file.image.ad.info(TikTokBusinessContracts1.File.Image.Ad.Request.InfoQuery(advertiserId: advertiserId, imageIds: imageIds))
    }

    public func upload(
        imageFile: HTTP.Body.Multipart.File? = nil,
        advertiserId: String? = nil,
        fileId: String? = nil,
        fileName: String? = nil,
        imageSignature: String? = nil,
        imageUrl: String? = nil,
        uploadType: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.File.Image.Ad.Reply.Upload {
        try await self.contract.file.image.ad.upload(
            TikTokBusinessContracts1.File.Image.Ad.Request.Upload(
                imageFile: imageFile,
                advertiserId: advertiserId,
                fileId: fileId,
                fileName: fileName,
                imageSignature: imageSignature,
                imageUrl: imageUrl,
                uploadType: uploadType
            )
        )
    }
}
