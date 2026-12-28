public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Dmp.CustomAudience {
    public struct File: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Dmp.CustomAudience {
    public var file: TikTok.Business.Path.Dmp.CustomAudience.File { .init(contract: contract) }
}

extension TikTok.Business.Path.Dmp.CustomAudience.File {
    public func upload(
        file: HTTP.Body.Multipart.File,
        advertiserId: String,
        calculateType: TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload.Values.CalculateType,
        fileSignature: String,
        name: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Dmp.CustomAudience.File.Reply.Upload {
        try await self.contract.dmp.customAudience.file.upload(
            TikTokBusinessContracts2.Dmp.CustomAudience.File.Request.Upload(file: file, advertiserId: advertiserId, calculateType: calculateType, fileSignature: fileSignature, name: name)
        )
    }
}
