public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct Offline: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var offline: TikTok.Business.Path.Offline { .init(contract: contract) }
}

extension TikTok.Business.Path.Offline {
    public func create(advertiserId: String, description: String, name: String, autoTracking: Bool? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Offline.Reply.Create {
        try await self.contract.offline.create(TikTokBusinessContracts2.Offline.Request.Create(advertiserId: advertiserId, description: description, name: name, autoTracking: autoTracking))
    }

    public func delete(advertiserId: String, eventSetId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Offline.Reply.Delete {
        try await self.contract.offline.delete(TikTokBusinessContracts2.Offline.Request.Delete(advertiserId: advertiserId, eventSetId: eventSetId))
    }

    public func get(advertiserId: String? = nil, eventSetIds: JSON.Text<[String]>? = nil, name: String? = nil) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Offline.Reply.Get {
        try await self.contract.offline.get(TikTokBusinessContracts2.Offline.Request.GetQuery(advertiserId: advertiserId, eventSetIds: eventSetIds, name: name))
    }

    public func update(
        advertiserId: String,
        eventSetId: String,
        autoTracking: Bool? = nil,
        name: String? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Offline.Reply.Update {
        try await self.contract.offline.update(TikTokBusinessContracts2.Offline.Request.Update(advertiserId: advertiserId, eventSetId: eventSetId, autoTracking: autoTracking, name: name))
    }
}
