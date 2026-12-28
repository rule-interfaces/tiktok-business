public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.Creative {
    public struct Image: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Creative {
    public var image: TikTok.Business.Path.Creative.Image { .init(contract: contract) }
}

extension TikTok.Business.Path.Creative.Image {
    public func edit(
        advertiserId: String,
        height: Int64,
        imageId: String,
        width: Int64,
        editMethod: TikTokBusinessContracts2.Creative.Image.Request.Edit.EditMethod? = nil,
        imageName: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Image.Reply.Edit {
        try await self.contract.creative.image.edit(
            TikTokBusinessContracts2.Creative.Image.Request.Edit(advertiserId: advertiserId, height: height, imageId: imageId, width: width, editMethod: editMethod, imageName: imageName)
        )
    }
}
