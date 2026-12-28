public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_2
public import TikTok_Business_Types

extension TikTok.Business.Path.GmvMax {
    public struct Report: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.GmvMax {
    public var report: TikTok.Business.Path.GmvMax.Report { .init(contract: contract) }
}

extension TikTok.Business.Path.GmvMax.Report {
    public func get(
        advertiserId: String,
        storeIds: JSON.Text<[String]>,
        dimensions: JSON.Text<[String]>,
        metrics: JSON.Text<[String]>,
        startDate: String,
        endDate: String,
        enableTotalMetrics: Bool? = nil,
        filtering: JSON.Text<TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.Filtering>? = nil,
        sortField: String? = nil,
        sortType: TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.SortType? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        contextInfo: JSON.Text<TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.ContextInfo>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.GmvMax.Report.Reply.Get {
        try await self.contract.gmvMax.report.get(
            TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery(
                advertiserId: advertiserId,
                storeIds: storeIds,
                dimensions: dimensions,
                metrics: metrics,
                startDate: startDate,
                endDate: endDate,
                enableTotalMetrics: enableTotalMetrics,
                filtering: filtering,
                sortField: sortField,
                sortType: sortType,
                page: page,
                pageSize: pageSize,
                contextInfo: contextInfo
            )
        )
    }
}
