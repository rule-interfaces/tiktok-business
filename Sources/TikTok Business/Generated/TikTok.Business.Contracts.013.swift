public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct Advertiser: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var advertiser: TikTok.Business.Path.Bc.Advertiser { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.Advertiser {
    public func create(
        advertiserInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.AdvertiserInfo,
        bcId: String,
        customerInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.CustomerInfo,
        billingGroupInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingGroupInfo? = nil,
        billingInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.BillingInfo? = nil,
        contactInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.ContactInfo? = nil,
        qualificationInfo: TikTokBusinessContracts1.Bc.Advertiser.Request.Create.QualificationInfo? = nil,
        tiedToBillingGroup: Bool? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Advertiser.Reply.Create {
        try await self.contract.bc.advertiser.create(
            TikTokBusinessContracts1.Bc.Advertiser.Request.Create(
                advertiserInfo: advertiserInfo,
                bcId: bcId,
                customerInfo: customerInfo,
                billingGroupInfo: billingGroupInfo,
                billingInfo: billingInfo,
                contactInfo: contactInfo,
                qualificationInfo: qualificationInfo,
                tiedToBillingGroup: tiedToBillingGroup
            )
        )
    }
}
