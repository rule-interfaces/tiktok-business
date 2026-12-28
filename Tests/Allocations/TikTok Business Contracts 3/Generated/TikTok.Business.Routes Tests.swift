#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import TikTok_Business_Contracts_3

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TikTokBusinessContracts3.Playable.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Playable.Delete.route) }
            Self.record("TikTokBusinessContracts3.Playable.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Playable.Get.route) }
            Self.record("TikTokBusinessContracts3.Playable.Save.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Playable.Save.route) }
            Self.record("TikTokBusinessContracts3.Playable.Upload.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Playable.Upload.route) }
            Self.record("TikTokBusinessContracts3.Playable.Validate.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Playable.Validate.route) }
            Self.record("TikTokBusinessContracts3.Report.Integrated.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Report.Integrated.Get.route) }
            Self.record("TikTokBusinessContracts3.Report.Task.Cancel.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Report.Task.Cancel.route) }
            Self.record("TikTokBusinessContracts3.Report.Task.Check.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Report.Task.Check.route) }
            Self.record("TikTokBusinessContracts3.Report.Task.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Report.Task.Create.route) }
            Self.record("TikTokBusinessContracts3.Search.Region.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Search.Region.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Ad.MaterialStatus.Update.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Ad.Status.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Ad.Status.Update.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Ad.Appeal.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Ad.Appeal.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Ad.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Ad.Create.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Ad.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Ad.Get.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Ad.ReviewInfo.route", expected: 4) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Ad.ReviewInfo.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Ad.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Ad.Update.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Adgroup.Status.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Adgroup.Status.Update.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Adgroup.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Adgroup.Create.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Adgroup.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Adgroup.Get.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Adgroup.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Adgroup.Update.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Campaign.Status.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Campaign.Status.Update.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Campaign.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Campaign.Create.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Campaign.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Campaign.Get.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Campaign.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Campaign.Update.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.MaterialReport.Breakdown.route", expected: 5) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.MaterialReport.Breakdown.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.MaterialReport.Overview.route", expected: 4) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.MaterialReport.Overview.route) }
            Self.record("TikTokBusinessContracts3.SmartPlus.Material.ReviewInfo.route", expected: 4) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Material.ReviewInfo.route) }
            Self.record("TikTokBusinessContracts3.Term.Check.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Term.Check.route) }
            Self.record("TikTokBusinessContracts3.Term.Confirm.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Term.Confirm.route) }
            Self.record("TikTokBusinessContracts3.Term.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts3.Term.Get.route) }
        }
    }
#endif
