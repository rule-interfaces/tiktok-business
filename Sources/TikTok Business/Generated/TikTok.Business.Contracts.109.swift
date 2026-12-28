public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Playable: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var playable: TikTok.Business.Path.Playable { .init(contract: contract) }
}

extension TikTok.Business.Path.Playable {
    public func delete(advertiserId: String, playableId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Playable.Reply.Delete {
        try await self.contract.playable.delete(TikTokBusinessContracts3.Playable.Request.Delete(advertiserId: advertiserId, playableId: playableId))
    }

    public func get(
        advertiserId: String,
        playableId: String? = nil,
        playableUrl: String? = nil,
        playableName: String? = nil,
        status: TikTokBusinessContracts3.Playable.Request.GetQuery.Status? = nil,
        operationStatus: TikTokBusinessContracts3.Playable.Request.GetQuery.OperationStatus? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Playable.Reply.Get {
        try await self.contract.playable.get(
            TikTokBusinessContracts3.Playable.Request.GetQuery(
                advertiserId: advertiserId,
                playableId: playableId,
                playableUrl: playableUrl,
                playableName: playableName,
                status: status,
                operationStatus: operationStatus,
                page: page,
                pageSize: pageSize
            )
        )
    }

    public func save(advertiserId: String, playableId: String, playableName: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Playable.Reply.Save {
        try await self.contract.playable.save(TikTokBusinessContracts3.Playable.Request.Save(advertiserId: advertiserId, playableId: playableId, playableName: playableName))
    }

    public func upload(
        advertiserId: String,
        playablePackage: HTTP.Body.Multipart.File? = nil,
        fileId: String? = nil,
        uploadType: TikTokBusinessContracts3.Playable.Request.Upload.Values.UploadType? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Playable.Reply.Upload {
        try await self.contract.playable.upload(TikTokBusinessContracts3.Playable.Request.Upload(advertiserId: advertiserId, playablePackage: playablePackage, fileId: fileId, uploadType: uploadType))
    }

    public func validate(advertiserId: String, playableId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Playable.Reply.Validate {
        try await self.contract.playable.validate(TikTokBusinessContracts3.Playable.Request.ValidateQuery(advertiserId: advertiserId, playableId: playableId))
    }
}
