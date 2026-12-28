public import Form_JSON
public import JSON
public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.Report {
    public struct Integrated: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Report {
    public var integrated: TikTok.Business.Path.Report.Integrated { .init(contract: contract) }
}

extension TikTok.Business.Path.Report.Integrated {
    public func get(
        reportType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.ReportType,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        enableTotalMetrics: Bool? = nil,
        multiAdvReportInUtcTime: Bool? = nil,
        queryMode: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.QueryMode? = nil,
        advertiserId: String? = nil,
        advertiserIds: JSON.Text<[String]>? = nil,
        bcId: String? = nil,
        serviceType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.ServiceType? = nil,
        dataLevel: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.DataLevel? = nil,
        dimensions: JSON.Text<[String]>? = nil,
        metrics: JSON.Text<[String]>? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        queryLifetime: Bool? = nil,
        orderField: String? = nil,
        orderType: TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.OrderType? = nil,
        filtering: JSON.Text<[TikTokBusinessContracts3.Report.Integrated.Request.GetQuery.Filtering]>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Report.Integrated.Reply.Get {
        try await self.contract.report.integrated.get(
            TikTokBusinessContracts3.Report.Integrated.Request.GetQuery(
                reportType: reportType,
                page: page,
                pageSize: pageSize,
                enableTotalMetrics: enableTotalMetrics,
                multiAdvReportInUtcTime: multiAdvReportInUtcTime,
                queryMode: queryMode,
                advertiserId: advertiserId,
                advertiserIds: advertiserIds,
                bcId: bcId,
                serviceType: serviceType,
                dataLevel: dataLevel,
                dimensions: dimensions,
                metrics: metrics,
                startDate: startDate,
                endDate: endDate,
                queryLifetime: queryLifetime,
                orderField: orderField,
                orderType: orderType,
                filtering: filtering
            )
        )
    }
}
