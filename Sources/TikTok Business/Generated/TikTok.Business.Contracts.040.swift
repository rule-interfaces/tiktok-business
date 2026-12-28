public import Form_JSON
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.File.Video {
    public struct Ad: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.File.Video {
    public var ad: TikTok.Business.Path.File.Video.Ad { .init(contract: contract) }
}

extension TikTok.Business.Path.File.Video.Ad {
    public func info(advertiserId: String, videoIds: JSON.Text<[String]>) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.File.Video.Ad.Reply.Info {
        try await self.contract.file.video.ad.info(TikTokBusinessContracts1.File.Video.Ad.Request.InfoQuery(advertiserId: advertiserId, videoIds: videoIds))
    }

    public func search(
        advertiserId: String,
        filtering: JSON.Text<TikTokBusinessContracts1.File.Video.Ad.Request.SearchQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.File.Video.Ad.Reply.Search {
        try await self.contract.file.video.ad.search(TikTokBusinessContracts1.File.Video.Ad.Request.SearchQuery(advertiserId: advertiserId, filtering: filtering, page: page, pageSize: pageSize))
    }

    public func upload(
        videoFile: HTTP.Body.Multipart.File? = nil,
        advertiserId: String? = nil,
        autoBindEnabled: Bool? = nil,
        autoFixEnabled: Bool? = nil,
        fileId: String? = nil,
        fileName: String? = nil,
        flawDetect: Bool? = nil,
        isThirdParty: Bool? = nil,
        uploadType: String? = nil,
        videoId: String? = nil,
        videoSignature: String? = nil,
        videoUrl: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.File.Video.Ad.Reply.Upload {
        try await self.contract.file.video.ad.upload(
            TikTokBusinessContracts1.File.Video.Ad.Request.Upload(
                videoFile: videoFile,
                advertiserId: advertiserId,
                autoBindEnabled: autoBindEnabled,
                autoFixEnabled: autoFixEnabled,
                fileId: fileId,
                fileName: fileName,
                flawDetect: flawDetect,
                isThirdParty: isThirdParty,
                uploadType: uploadType,
                videoId: videoId,
                videoSignature: videoSignature,
                videoUrl: videoUrl
            )
        )
    }
}
