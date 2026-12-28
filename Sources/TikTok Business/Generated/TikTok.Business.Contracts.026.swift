public import Coder
public import Email
public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct Member: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var member: TikTok.Business.Path.Bc.Member { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Member {
    public func assign(
        bcId: String,
        targetChildBcId: String,
        users: [TikTokBusinessContracts1.Bc.Member.Request.Assign.Users]
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Member.Reply.Assign {
        try await self.contract.bc.member.assign(TikTokBusinessContracts1.Bc.Member.Request.Assign(bcId: bcId, targetChildBcId: targetChildBcId, users: users))
    }

    public func delete(
        bcId: String,
        childBcId: String? = nil,
        userEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        userId: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Member.Reply.Delete {
        try await self.contract.bc.member.delete(TikTokBusinessContracts1.Bc.Member.Request.Delete(bcId: bcId, childBcId: childBcId, userEmail: userEmail, userId: userId))
    }

    public func get(
        bcId: String,
        childBcId: String? = nil,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.Member.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Member.Reply.Get {
        try await self.contract.bc.member.get(TikTokBusinessContracts1.Bc.Member.Request.GetQuery(bcId: bcId, childBcId: childBcId, filtering: filtering, page: page, pageSize: pageSize))
    }

    public func invite(
        assetIds: [String],
        bcId: String,
        emails: [Coder::Coder.Text<Email::Email.Address>],
        advertiserRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.AdvertiserRole? = nil,
        extUserRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.ExtUserRole? = nil,
        userRole: TikTokBusinessContracts1.Bc.Member.Request.Invite.UserRole? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Member.Reply.Invite {
        try await self.contract.bc.member.invite(
            TikTokBusinessContracts1.Bc.Member.Request.Invite(assetIds: assetIds, bcId: bcId, emails: emails, advertiserRole: advertiserRole, extUserRole: extUserRole, userRole: userRole)
        )
    }

    public func update(
        bcId: String,
        userId: String,
        childBcId: String? = nil,
        extUserRole: TikTokBusinessContracts1.Bc.Member.Request.Update.ExtUserRole? = nil,
        userName: String? = nil,
        userRole: TikTokBusinessContracts1.Bc.Member.Request.Update.UserRole? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Member.Reply.Update {
        try await self.contract.bc.member.update(
            TikTokBusinessContracts1.Bc.Member.Request.Update(bcId: bcId, userId: userId, childBcId: childBcId, extUserRole: extUserRole, userName: userName, userRole: userRole)
        )
    }
}
