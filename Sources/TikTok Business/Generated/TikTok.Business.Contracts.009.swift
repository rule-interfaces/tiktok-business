public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Advertiser: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var advertiser: TikTok.Business.Path.Advertiser { .init(contract: contract) }
}

extension TikTok.Business.Path.Advertiser {
    public func info(advertiserIds: JSON.Text<[String]>, fields: JSON.Text<[String]>? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Advertiser.Reply.Info {
        try await self.contract.advertiser.info(TikTokBusinessContracts1.Advertiser.Request.InfoQuery(advertiserIds: advertiserIds, fields: fields))
    }

    public func update(
        address: String? = nil,
        advertiserBudgets: [TikTokBusinessContracts1.Advertiser.Request.Update.AdvertiserBudgets]? = nil,
        advertiserId: String? = nil,
        advertiserName: String? = nil,
        bcId: Int64? = nil,
        budgetUpdateType: String? = nil,
        childBcId: Int64? = nil,
        company: String? = nil,
        contactEmail: String? = nil,
        contactName: String? = nil,
        contactNumber: String? = nil,
        licenseImageId: String? = nil,
        licenseNo: String? = nil,
        needSubmitCertificate: Bool? = nil,
        promotionLink: String? = nil,
        qualificationImages: [TikTokBusinessContracts1.Advertiser.Request.Update.QualificationImages]? = nil,
        taxMap: [String: String]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Advertiser.Reply.Update {
        try await self.contract.advertiser.update(
            TikTokBusinessContracts1.Advertiser.Request.Update(
                address: address,
                advertiserBudgets: advertiserBudgets,
                advertiserId: advertiserId,
                advertiserName: advertiserName,
                bcId: bcId,
                budgetUpdateType: budgetUpdateType,
                childBcId: childBcId,
                company: company,
                contactEmail: contactEmail,
                contactName: contactName,
                contactNumber: contactNumber,
                licenseImageId: licenseImageId,
                licenseNo: licenseNo,
                needSubmitCertificate: needSubmitCertificate,
                promotionLink: promotionLink,
                qualificationImages: qualificationImages,
                taxMap: taxMap
            )
        )
    }
}
