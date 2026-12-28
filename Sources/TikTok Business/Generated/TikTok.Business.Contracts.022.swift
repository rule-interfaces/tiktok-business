public import Coder
public import Email
public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct BillingGroup: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var billingGroup: TikTok.Business.Path.Bc.BillingGroup { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.BillingGroup {
    public func create(
        advertiserIds: [String],
        bcId: String,
        billingGroupName: String,
        billingGroupEmails: [String]? = nil,
        billingGroupType: TikTokBusinessContracts1.Bc.BillingGroup.Request.Create.BillingGroupType? = nil,
        isPrimary: Bool? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.BillingGroup.Reply.Create {
        try await self.contract.bc.billingGroup.create(
            TikTokBusinessContracts1.Bc.BillingGroup.Request.Create(
                advertiserIds: advertiserIds,
                bcId: bcId,
                billingGroupName: billingGroupName,
                billingGroupEmails: billingGroupEmails,
                billingGroupType: billingGroupType,
                isPrimary: isPrimary
            )
        )
    }

    public func get(
        bcId: String,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.BillingGroup.Reply.Get {
        try await self.contract.bc.billingGroup.get(TikTokBusinessContracts1.Bc.BillingGroup.Request.GetQuery(bcId: bcId, filtering: filtering, page: page, pageSize: pageSize))
    }

    public func update(
        bcId: String,
        billingGroupId: String,
        addAdvertiserIds: [String]? = nil,
        deleteAdvertiserIds: [String]? = nil,
        isPrimary: Bool? = nil,
        newBillingGroupEmails: [Coder::Coder.Text<Email::Email.Address>]? = nil,
        newBillingGroupName: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.BillingGroup.Reply.Update {
        try await self.contract.bc.billingGroup.update(
            TikTokBusinessContracts1.Bc.BillingGroup.Request.Update(
                bcId: bcId,
                billingGroupId: billingGroupId,
                addAdvertiserIds: addAdvertiserIds,
                deleteAdvertiserIds: deleteAdvertiserIds,
                isPrimary: isPrimary,
                newBillingGroupEmails: newBillingGroupEmails,
                newBillingGroupName: newBillingGroupName
            )
        )
    }
}
