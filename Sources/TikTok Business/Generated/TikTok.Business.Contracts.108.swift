public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path {
    public struct PangleBlockList: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path {
    public var pangleBlockList: TikTok.Business.Path.PangleBlockList { .init(contract: contract) }
}

extension TikTok.Business.Path.PangleBlockList {
    public func get(advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.PangleBlockList.Reply.Get {
        try await self.contract.pangleBlockList.get(TikTokBusinessContracts2.PangleBlockList.Request.GetQuery(advertiserId: advertiserId))
    }

    public func update(
        advertiserId: String,
        addAppList: [String]? = nil,
        clearOldApp: Bool? = nil,
        deleteAppList: [String]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.PangleBlockList.Reply.Update {
        try await self.contract.pangleBlockList.update(
            TikTokBusinessContracts2.PangleBlockList.Request.Update(advertiserId: advertiserId, addAppList: addAppList, clearOldApp: clearOldApp, deleteAppList: deleteAppList)
        )
    }
}
