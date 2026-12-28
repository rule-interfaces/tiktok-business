public import Form_JSON
public import JSON
public import JSON_Decimal
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Bc: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var bc: TikTok.Business.Path.Bc { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc {
    public func create(
        bcName: String,
        timezone: String,
        companyName: String? = nil,
        contactInfo: TikTokBusinessContracts1.Bc.Request.Create.ContactInfo? = nil,
        currency: String? = nil,
        pluginPartner: String? = nil,
        registeredArea: String? = nil,
        type: TikTokBusinessContracts1.Bc.Request.Create.TypeValue? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Reply.Create {
        try await self.contract.bc.create(
            TikTokBusinessContracts1.Bc.Request.Create(
                bcName: bcName,
                timezone: timezone,
                companyName: companyName,
                contactInfo: contactInfo,
                currency: currency,
                pluginPartner: pluginPartner,
                registeredArea: registeredArea,
                type: type
            )
        )
    }

    public func get(
        bcId: String? = nil,
        scene: TikTokBusinessContracts1.Bc.Request.GetQuery.Scene? = nil,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Reply.Get {
        try await self.contract.bc.get(TikTokBusinessContracts1.Bc.Request.GetQuery(bcId: bcId, scene: scene, filtering: filtering, page: page, pageSize: pageSize))
    }

    public func transfer(
        bcId: String,
        transferType: TikTokBusinessContracts1.Bc.Request.Transfer.TransferType,
        advertiserId: String? = nil,
        cashAmount: JSON.Decimal? = nil,
        childBcId: String? = nil,
        grantAmount: JSON.Decimal? = nil,
        requestId: String? = nil,
        transferLevel: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.Reply.Transfer {
        try await self.contract.bc.transfer(
            TikTokBusinessContracts1.Bc.Request.Transfer(
                bcId: bcId,
                transferType: transferType,
                advertiserId: advertiserId,
                cashAmount: cashAmount,
                childBcId: childBcId,
                grantAmount: grantAmount,
                requestId: requestId,
                transferLevel: transferLevel
            )
        )
    }
}
