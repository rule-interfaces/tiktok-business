public import Coder
public import IETF_RFC_3339
public import TikTok_Business_Contracts_3
public import TikTok_Business_Types

extension TikTok.Business.Path.Report {
    public struct Task: Sendable {
        package let contract: TikTokBusinessContracts.API
    }
}

extension TikTok.Business.Path.Report {
    public var task: TikTok.Business.Path.Report.Task { .init(contract: contract) }
}

extension TikTok.Business.Path.Report.Task {
    public func cancel(advertiserId: String, taskId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Report.Task.Reply.Cancel {
        try await self.contract.report.task.cancel(TikTokBusinessContracts3.Report.Task.Request.Cancel(advertiserId: advertiserId, taskId: taskId))
    }

    public func check(taskId: String, advertiserId: String) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Report.Task.Reply.Check {
        try await self.contract.report.task.check(TikTokBusinessContracts3.Report.Task.Request.CheckQuery(taskId: taskId, advertiserId: advertiserId))
    }

    public func create(
        dimensions: [String],
        reportType: TikTokBusinessContracts3.Report.Task.Request.Create.ReportType,
        advertiserId: String? = nil,
        advertiserIds: [String]? = nil,
        dataLevel: TikTokBusinessContracts3.Report.Task.Request.Create.DataLevel? = nil,
        enableReportTitleTranslation: Bool? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        fileName: String? = nil,
        filtering: [TikTokBusinessContracts3.Report.Task.Request.Create.Filtering]? = nil,
        metrics: [String]? = nil,
        orderField: String? = nil,
        orderType: TikTokBusinessContracts3.Report.Task.Request.Create.OrderType? = nil,
        outputFormat: TikTokBusinessContracts3.Report.Task.Request.Create.OutputFormat? = nil,
        queryLifetime: Bool? = nil,
        serviceType: TikTokBusinessContracts3.Report.Task.Request.Create.ServiceType? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts3.Report.Task.Reply.Create {
        try await self.contract.report.task.create(
            TikTokBusinessContracts3.Report.Task.Request.Create(
                dimensions: dimensions,
                reportType: reportType,
                advertiserId: advertiserId,
                advertiserIds: advertiserIds,
                dataLevel: dataLevel,
                enableReportTitleTranslation: enableReportTitleTranslation,
                endDate: endDate,
                fileName: fileName,
                filtering: filtering,
                metrics: metrics,
                orderField: orderField,
                orderType: orderType,
                outputFormat: outputFormat,
                queryLifetime: queryLifetime,
                serviceType: serviceType,
                startDate: startDate
            )
        )
    }
}
