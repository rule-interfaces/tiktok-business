public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct Image: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var image: TikTok.Business.Path.Bc.Image { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Image {
    public func upload(bcId: String, imageFile: HTTP.Body.Multipart.File? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Image.Reply.Upload {
        try await self.contract.bc.image.upload(TikTokBusinessContracts1.Bc.Image.Request.Upload(bcId: bcId, imageFile: imageFile))
    }
}
