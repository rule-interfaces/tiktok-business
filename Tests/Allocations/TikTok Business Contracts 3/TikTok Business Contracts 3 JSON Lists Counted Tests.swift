#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import TikTok_Business_Contracts_3

    extension Allocations {
        @Test
        func `Contracts3 SmartPlus Ad Request ReviewInfoQuery init`() {
            let smartPlusAdIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery.init(advertiserId:smartPlusAdIds:extraInfoSetting:lang:contextInfo:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery(advertiserId: "7", smartPlusAdIds: smartPlusAdIds))
            }
        }

        @Test
        func `Contracts3 SmartPlus MaterialReport Request BreakdownQuery init`() {
            let dimensions: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Dimensions]> = .init([.mainMaterialId])
            let startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate> = .init(text: "2026-12-28")
            let endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate> = .init(text: "2026-12-28")
            Self.record(
                "TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.init(advertiserId:dimensions:startDate:endDate:metrics:filtering:sortField:sortType:page:pageSize:)",
                expected: 0
            ) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery(advertiserId: "7", dimensions: dimensions, startDate: startDate, endDate: endDate)) }
        }

        @Test
        func `Contracts3 SmartPlus MaterialReport Request OverviewQuery init`() {
            let dimensions: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Dimensions]> = .init([.advertiserId])
            Self.record(
                "TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.init(advertiserId:dimensions:metrics:startDate:endDate:queryLifetime:filtering:sortField:sortType:page:pageSize:)",
                expected: 0
            ) { Benchmark.consume(TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery(advertiserId: "7", dimensions: dimensions)) }
        }

        @Test
        func `Contracts3 SmartPlus Material Request ReviewInfoQuery init`() {
            let adMaterialIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery.init(advertiserId:adMaterialIds:extraInfoSetting:lang:contextInfo:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery(advertiserId: "7", adMaterialIds: adMaterialIds))
            }
        }
    }
#endif
