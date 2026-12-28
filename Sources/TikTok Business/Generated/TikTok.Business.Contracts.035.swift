public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Campaign.GmvMax {
    public struct Session: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Campaign.GmvMax {
    public var session: TikTok.Business.Path.Campaign.GmvMax.Session { .init(contract: contract) }
}

extension TikTok.Business.Path.Campaign.GmvMax.Session {
    public func create(
        advertiserId: String,
        campaignId: String,
        session: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create.Session,
        storeId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Create {
        try await self.contract.campaign.gmvMax.session.create(
            TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Create(advertiserId: advertiserId, campaignId: campaignId, session: session, storeId: storeId)
        )
    }

    public func delete(advertiserId: String, sessionId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Delete {
        try await self.contract.campaign.gmvMax.session.delete(TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Delete(advertiserId: advertiserId, sessionId: sessionId))
    }

    public func get(advertiserId: String, sessionIds: JSON.Text<[String]>) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Get {
        try await self.contract.campaign.gmvMax.session.get(TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.GetQuery(advertiserId: advertiserId, sessionIds: sessionIds))
    }

    public func list(campaignId: String, advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.List {
        try await self.contract.campaign.gmvMax.session.list(TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.ListQuery(campaignId: campaignId, advertiserId: advertiserId))
    }

    public func update(
        advertiserId: String,
        campaignId: String,
        session: TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update.Session,
        sessionId: String,
        storeId: String
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Campaign.GmvMax.Session.Reply.Update {
        try await self.contract.campaign.gmvMax.session.update(
            TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.Update(advertiserId: advertiserId, campaignId: campaignId, session: session, sessionId: sessionId, storeId: storeId)
        )
    }
}
