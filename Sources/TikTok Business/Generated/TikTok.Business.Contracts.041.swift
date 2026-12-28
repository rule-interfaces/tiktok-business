public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Identity: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var identity: TikTok.Business.Path.Identity { .init(contract: contract) }
}

extension TikTok.Business.Path.Identity {
    public func create(advertiserId: String, displayName: String, imageUri: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Identity.Reply.Create {
        try await self.contract.identity.create(TikTokBusinessContracts1.Identity.Request.Create(advertiserId: advertiserId, displayName: displayName, imageUri: imageUri))
    }

    public func get(
        advertiserId: String,
        identityType: TikTokBusinessContracts1.Identity.Request.GetQuery.IdentityType? = nil,
        identityAuthorizedBcId: String? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Identity.Reply.Get {
        try await self.contract.identity.get(
            TikTokBusinessContracts1.Identity.Request.GetQuery(advertiserId: advertiserId, identityType: identityType, identityAuthorizedBcId: identityAuthorizedBcId, page: page, pageSize: pageSize)
        )
    }
}
