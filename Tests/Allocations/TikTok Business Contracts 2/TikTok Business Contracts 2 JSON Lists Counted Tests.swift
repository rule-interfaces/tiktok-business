#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import TikTok_Business_Contracts_2

    extension Allocations {
        @Test
        func `Contracts2 Blockedword Request CheckQuery init`() {
            let blockedWords: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts2.Blockedword.Request.CheckQuery.init(advertiserId:blockedWords:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts2.Blockedword.Request.CheckQuery(advertiserId: "7", blockedWords: blockedWords))
            }
        }

        @Test
        func `Contracts2 Dmp CustomAudience Apply RequestValues LogQuery init`() {
            let customAudienceIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.LogQuery.init(advertiserId:customAudienceIds:page:pageSize:timezone:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.LogQuery(advertiserId: "7", customAudienceIds: customAudienceIds))
            }
        }

        @Test
        func `Contracts2 Dmp CustomAudience Request GetQuery init`() {
            let customAudienceIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Request.GetQuery.init(advertiserId:customAudienceIds:historySize:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Request.GetQuery(advertiserId: "7", customAudienceIds: customAudienceIds))
            }
        }

        @Test
        func `Contracts2 GmvMax CustomAnchorVideoList Request GetQuery init`() {
            let customAnchorVideoList: JSON.Text<[TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList]> = .init([.init(itemId: "7")])
            Self.record("TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.init(advertiserId:campaignCustomAnchorVideoId:customAnchorVideoList:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery(advertiserId: 7, campaignCustomAnchorVideoId: 7, customAnchorVideoList: customAnchorVideoList))
            }
        }

        @Test
        func `Contracts2 GmvMax OccupiedCustomShopAds Request ListQuery init`() {
            let assetIds: JSON.Text<[String]> = .init(["7"])
            let occupiedAssetType: TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery.OccupiedAssetType = .shop
            Self.record("TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery.init(advertiserId:storeId:assetIds:occupiedAssetType:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery(advertiserId: "7", storeId: "7", assetIds: assetIds, occupiedAssetType: occupiedAssetType))
            }
        }

        @Test
        func `Contracts2 GmvMax Report Request GetQuery init`() {
            let storeIds: JSON.Text<[String]> = .init(["7"])
            let dimensions: JSON.Text<[String]> = .init(["7"])
            let metrics: JSON.Text<[String]> = .init(["7"])
            Self.record(
                "TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery.init(advertiserId:storeIds:dimensions:metrics:startDate:endDate:enableTotalMetrics:filtering:sortField:sortType:page:pageSize:contextInfo:)",
                expected: 0
            ) {
                Benchmark.consume(
                    TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery(advertiserId: "7", storeIds: storeIds, dimensions: dimensions, metrics: metrics, startDate: "7", endDate: "7")
                )
            }
        }

        @Test
        func `Contracts2 Optimizer Rule Result Request GetQuery init`() {
            let resultDetail: JSON.Text<[TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.ResultDetail]> = .init([.init(execId: "7", ruleId: "7")])
            Self.record("TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.init(advertiserId:resultDetail:lang:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery(advertiserId: "7", resultDetail: resultDetail))
            }
        }

        @Test
        func `Contracts2 Optimizer Rule Request GetQuery init`() {
            let ruleIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts2.Optimizer.Rule.Request.GetQuery.init(advertiserId:ruleIds:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts2.Optimizer.Rule.Request.GetQuery(advertiserId: "7", ruleIds: ruleIds))
            }
        }
    }
#endif
