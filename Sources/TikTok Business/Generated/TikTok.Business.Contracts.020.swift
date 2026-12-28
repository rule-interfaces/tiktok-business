public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_1
public import TikTok_Business_Types

extension TikTok.Business.Path.Bc {
    public struct AssetGroup: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Bc {
    public var assetGroup: TikTok.Business.Path.Bc.AssetGroup { .init(contract: contract) }
}

extension TikTok.Business.Path.Bc.AssetGroup {
    public func create(
        assetGroupName: String,
        assets: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Assets],
        bcId: String,
        members: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Create.Members]
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.AssetGroup.Reply.Create {
        try await self.contract.bc.assetGroup.create(TikTokBusinessContracts1.Bc.AssetGroup.Request.Create(assetGroupName: assetGroupName, assets: assets, bcId: bcId, members: members))
    }

    public func delete(assetGroupIds: [String], bcId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.AssetGroup.Reply.Delete {
        try await self.contract.bc.assetGroup.delete(TikTokBusinessContracts1.Bc.AssetGroup.Request.Delete(assetGroupIds: assetGroupIds, bcId: bcId))
    }

    public func get(
        bcId: String,
        assetGroupId: String,
        queryEntity: TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery.QueryEntity,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.AssetGroup.Reply.Get {
        try await self.contract.bc.assetGroup.get(
            TikTokBusinessContracts1.Bc.AssetGroup.Request.GetQuery(bcId: bcId, assetGroupId: assetGroupId, queryEntity: queryEntity, filtering: filtering, page: page, pageSize: pageSize)
        )
    }

    public func list(
        bcId: String,
        filtering: JSON.Text<TikTokBusinessContracts1.Bc.AssetGroup.Request.ListQuery.Filtering>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.AssetGroup.Reply.List {
        try await self.contract.bc.assetGroup.list(TikTokBusinessContracts1.Bc.AssetGroup.Request.ListQuery(bcId: bcId, filtering: filtering, page: page, pageSize: pageSize))
    }

    public func update(
        assetGroupId: String,
        bcId: String,
        updateEntity: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.UpdateEntity,
        action: TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Action? = nil,
        assetGroupName: String? = nil,
        assets: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Assets]? = nil,
        members: [TikTokBusinessContracts1.Bc.AssetGroup.Request.Update.Members]? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Bc.AssetGroup.Reply.Update {
        try await self.contract.bc.assetGroup.update(
            TikTokBusinessContracts1.Bc.AssetGroup.Request.Update(
                assetGroupId: assetGroupId,
                bcId: bcId,
                updateEntity: updateEntity,
                action: action,
                assetGroupName: assetGroupName,
                assets: assets,
                members: members
            )
        )
    }
}
