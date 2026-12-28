public import Coder
public import Form_JSON
public import IETF_RFC_3339
public import JSON
public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.SmartPlus {
    public struct MaterialReport: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.SmartPlus {
    public var materialReport: TikTok.Business.Path.SmartPlus.MaterialReport { .init(contract: contract) }
}

extension TikTok.Business.Path.SmartPlus.MaterialReport {
    public func breakdown(
        advertiserId: String,
        dimensions: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Dimensions]>,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        metrics: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Metrics]>? = nil,
        filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Filtering>? = nil,
        sortField: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.SortField? = nil,
        sortType: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.SortType? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Breakdown {
        try await self.contract.smartPlus.materialReport.breakdown(
            TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery(
                advertiserId: advertiserId,
                dimensions: dimensions,
                startDate: startDate,
                endDate: endDate,
                metrics: metrics,
                filtering: filtering,
                sortField: sortField,
                sortType: sortType,
                page: page,
                pageSize: pageSize
            )
        )
    }

    public func overview(
        advertiserId: String,
        dimensions: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Dimensions]>,
        metrics: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Metrics]>? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        queryLifetime: Bool? = nil,
        filtering: JSON.Text<TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Filtering>? = nil,
        sortField: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.SortField? = nil,
        sortType: TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.SortType? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.SmartPlus.MaterialReport.Reply.Overview {
        try await self.contract.smartPlus.materialReport.overview(
            TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery(
                advertiserId: advertiserId,
                dimensions: dimensions,
                metrics: metrics,
                startDate: startDate,
                endDate: endDate,
                queryLifetime: queryLifetime,
                filtering: filtering,
                sortField: sortField,
                sortType: sortType,
                page: page,
                pageSize: pageSize
            )
        )
    }
}
