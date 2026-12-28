#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import TikTok_Business_Contracts_1

    extension Allocations {
        @Test
        func `Contracts1 Ad Aco Request GetQuery init`() {
            let adgroupIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts1.Ad.Aco.Request.GetQuery.init(advertiserId:adgroupIds:excludeFieldTypesInResponse:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.Ad.Aco.Request.GetQuery(advertiserId: "7", adgroupIds: adgroupIds))
            }
        }

        @Test
        func `Contracts1 Advertiser Request InfoQuery init`() {
            let advertiserIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts1.Advertiser.Request.InfoQuery.init(advertiserIds:fields:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.Advertiser.Request.InfoQuery(advertiserIds: advertiserIds))
            }
        }

        @Test
        func `Contracts1 Bc Member Request Invite init`() {
            let assetIds: [String] = ["7"]
            let emails: [Coder::Coder.Text<Email::Email.Address>] = [.init(text: "a@example.com")]
            Self.record("TikTokBusinessContracts1.Bc.Member.Request.Invite.init(assetIds:bcId:emails:advertiserRole:extUserRole:userRole:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.Bc.Member.Request.Invite(assetIds: assetIds, bcId: "7", emails: emails))
            }
        }

        @Test
        func `Contracts1 Campaign GmvMax Session Request GetQuery init`() {
            let sessionIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.GetQuery.init(advertiserId:sessionIds:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.GetQuery(advertiserId: "7", sessionIds: sessionIds))
            }
        }

        @Test
        func `Contracts1 File Image Ad Request InfoQuery init`() {
            let imageIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts1.File.Image.Ad.Request.InfoQuery.init(advertiserId:imageIds:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.File.Image.Ad.Request.InfoQuery(advertiserId: "7", imageIds: imageIds))
            }
        }

        @Test
        func `Contracts1 File Video Ad Request InfoQuery init`() {
            let videoIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts1.File.Video.Ad.Request.InfoQuery.init(advertiserId:videoIds:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.File.Video.Ad.Request.InfoQuery(advertiserId: "7", videoIds: videoIds))
            }
        }

        @Test
        func `Contracts1 Pixel Event Request StatsQuery init`() {
            let pixelIds: JSON.Text<[String]> = .init(["7"])
            let dateRange: JSON.Text<TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery.DateRange> = .init(.init(endDate: "2026-12-28", startDate: "2026-12-01"))
            Self.record("TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery.init(advertiserId:pixelIds:dateRange:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery(advertiserId: "7", pixelIds: pixelIds, dateRange: dateRange))
            }
        }

        @Test
        func `Contracts1 Tool ContextualTag Request InfoQuery init`() {
            let contextualTagIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts1.Tool.ContextualTag.Request.InfoQuery.init(advertiserId:contextualTagIds:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.Tool.ContextualTag.Request.InfoQuery(advertiserId: "7", contextualTagIds: contextualTagIds))
            }
        }

        @Test
        func `Contracts1 Tool Hashtag Request GetQuery init`() {
            let keywordIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts1.Tool.Hashtag.Request.GetQuery.init(advertiserId:keywordIds:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.Tool.Hashtag.Request.GetQuery(advertiserId: "7", keywordIds: keywordIds))
            }
        }

        @Test
        func `Contracts1 Tool Hashtag Request RecommendQuery init`() {
            let keywords: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery.init(advertiserId:keywords:operator:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery(advertiserId: "7", keywords: keywords))
            }
        }

        @Test
        func `Contracts1 Tool Targeting Request ListQuery init`() {
            let locationIds: JSON.Text<[String]> = .init(["7"])
            Self.record("TikTokBusinessContracts1.Tool.Targeting.Request.ListQuery.init(advertiserId:locationIds:)", expected: 0) {
                Benchmark.consume(TikTokBusinessContracts1.Tool.Targeting.Request.ListQuery(advertiserId: "7", locationIds: locationIds))
            }
        }

        @Test
        func `Contracts1 Tool Request RegionQuery init`() {
            let placements: JSON.Text<[String]> = .init(["7"])
            Self.record(
                "TikTokBusinessContracts1.Tool.Request.RegionQuery.init(advertiserId:placements:objectiveType:promotionTargetType:operatingSystem:brandSafetyType:brandSafetyPartner:levelRange:rfCampaignType:)",
                expected: 0
            ) { Benchmark.consume(TikTokBusinessContracts1.Tool.Request.RegionQuery(advertiserId: "7", placements: placements, objectiveType: "7")) }
        }

        @Test
        func `Contracts1 Tool Request VboStatusQuery init`() {
            let objectiveType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.ObjectiveType = .reach
            let promotionType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.PromotionType = .appAndroid
            let placements: JSON.Text<[TikTokBusinessContracts1.Tool.Request.VboStatusQuery.Placements]> = .init([.placementTiktok])
            Self.record(
                "TikTokBusinessContracts1.Tool.Request.VboStatusQuery.init(advertiserId:objectiveType:promotionType:placements:pixelId:appId:optimizationEvent:ios14QuotaType:appPromotionType:storeId:campaignAppProfilePageState:isSmartPerformanceCampaign:budgetOptimizeOn:campaignType:isAdvancedDedicatedCampaign:disableSkanCampaign:bidAlignType:)",
                expected: 0
            ) { Benchmark.consume(TikTokBusinessContracts1.Tool.Request.VboStatusQuery(advertiserId: "7", objectiveType: objectiveType, promotionType: promotionType, placements: placements)) }
        }
    }
#endif
