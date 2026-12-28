public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct Pixel: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var pixel: TikTok.Business.Path.Bc.Pixel { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Pixel {
    public func transfer(bcId: String, pixelCode: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Pixel.Reply.Transfer {
        try await self.contract.bc.pixel.transfer(TikTokBusinessContracts1.Bc.Pixel.Request.Transfer(bcId: bcId, pixelCode: pixelCode))
    }
}
