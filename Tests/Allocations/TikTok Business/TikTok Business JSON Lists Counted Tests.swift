#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Testing
    import TikTok_Business

    extension Allocations {
        static var answering: TikTok.Business.API {
            TikTok.Business.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:))) })
        }

        @Test
        func `Ad Aco get`() {
            let adgroupIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).ad.aco
            Self.record(
                "TikTok.Business.Path.Ad.Aco.get(advertiserId:adgroupIds:excludeFieldTypesInResponse:)",
                within: { do { Benchmark.consume(try await api.ad.aco.get(TikTokBusinessContracts1.Ad.Aco.Request.GetQuery(advertiserId: "7", adgroupIds: adgroupIds))) } catch {} },
                { do { Benchmark.consume(try await step.get(advertiserId: "7", adgroupIds: adgroupIds)) } catch {} }
            )
        }

        @Test
        func `Advertiser info`() {
            let advertiserIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).advertiser
            Self.record(
                "TikTok.Business.Path.Advertiser.info(advertiserIds:fields:)",
                within: { do { Benchmark.consume(try await api.advertiser.info(TikTokBusinessContracts1.Advertiser.Request.InfoQuery(advertiserIds: advertiserIds))) } catch {} },
                { do { Benchmark.consume(try await step.info(advertiserIds: advertiserIds)) } catch {} }
            )
        }

        @Test
        func `Bc Member invite`() {
            let assetIds: [String] = ["7"]
            let emails: [Coder::Coder.Text<Email::Email.Address>] = [.init(text: "a@example.com")]
            let api = Self.answering
            let step = TikTok.Business.Path(api).bc.member
            Self.record(
                "TikTok.Business.Path.Bc.Member.invite(assetIds:bcId:emails:advertiserRole:extUserRole:userRole:)",
                within: { do { Benchmark.consume(try await api.bc.member.invite(TikTokBusinessContracts1.Bc.Member.Request.Invite(assetIds: assetIds, bcId: "7", emails: emails))) } catch {} },
                { do { Benchmark.consume(try await step.invite(assetIds: assetIds, bcId: "7", emails: emails)) } catch {} }
            )
        }

        @Test
        func `Campaign GmvMax Session get`() {
            let sessionIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).campaign.gmvMax.session
            Self.record(
                "TikTok.Business.Path.Campaign.GmvMax.Session.get(advertiserId:sessionIds:)",
                within: {
                    do {
                        Benchmark.consume(try await api.campaign.gmvMax.session.get(TikTokBusinessContracts1.Campaign.GmvMax.Session.Request.GetQuery(advertiserId: "7", sessionIds: sessionIds)))
                    } catch {}
                },
                { do { Benchmark.consume(try await step.get(advertiserId: "7", sessionIds: sessionIds)) } catch {} }
            )
        }

        @Test
        func `File Image Ad info`() {
            let imageIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).file.image.ad
            Self.record(
                "TikTok.Business.Path.File.Image.Ad.info(advertiserId:imageIds:)",
                within: { do { Benchmark.consume(try await api.file.image.ad.info(TikTokBusinessContracts1.File.Image.Ad.Request.InfoQuery(advertiserId: "7", imageIds: imageIds))) } catch {} },
                { do { Benchmark.consume(try await step.info(advertiserId: "7", imageIds: imageIds)) } catch {} }
            )
        }

        @Test
        func `File Video Ad info`() {
            let videoIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).file.video.ad
            Self.record(
                "TikTok.Business.Path.File.Video.Ad.info(advertiserId:videoIds:)",
                within: { do { Benchmark.consume(try await api.file.video.ad.info(TikTokBusinessContracts1.File.Video.Ad.Request.InfoQuery(advertiserId: "7", videoIds: videoIds))) } catch {} },
                { do { Benchmark.consume(try await step.info(advertiserId: "7", videoIds: videoIds)) } catch {} }
            )
        }

        @Test
        func `Pixel Event stats`() {
            let pixelIds: JSON.Text<[String]> = .init(["7"])
            let dateRange: JSON.Text<TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery.DateRange> = .init(.init(endDate: "2026-12-28", startDate: "2026-12-01"))
            let api = Self.answering
            let step = TikTok.Business.Path(api).pixel.event
            Self.record(
                "TikTok.Business.Path.Pixel.Event.stats(advertiserId:pixelIds:dateRange:)",
                within: {
                    do {
                        Benchmark.consume(try await api.pixel.event.stats(TikTokBusinessContracts1.Pixel.Event.Request.StatsQuery(advertiserId: "7", pixelIds: pixelIds, dateRange: dateRange)))
                    } catch {}
                },
                { do { Benchmark.consume(try await step.stats(advertiserId: "7", pixelIds: pixelIds, dateRange: dateRange)) } catch {} }
            )
        }

        @Test
        func `Tool region`() {
            let placements: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).tool
            Self.record(
                "TikTok.Business.Path.Tool.region(advertiserId:placements:objectiveType:promotionTargetType:operatingSystem:brandSafetyType:brandSafetyPartner:levelRange:rfCampaignType:)",
                within: {
                    do { Benchmark.consume(try await api.tool.region(TikTokBusinessContracts1.Tool.Request.RegionQuery(advertiserId: "7", placements: placements, objectiveType: "7"))) } catch {}
                },
                { do { Benchmark.consume(try await step.region(advertiserId: "7", placements: placements, objectiveType: "7")) } catch {} }
            )
        }

        @Test
        func `Tool vboStatus`() {
            let objectiveType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.ObjectiveType = .reach
            let promotionType: TikTokBusinessContracts1.Tool.Request.VboStatusQuery.PromotionType = .appAndroid
            let placements: JSON.Text<[TikTokBusinessContracts1.Tool.Request.VboStatusQuery.Placements]> = .init([.placementTiktok])
            let api = Self.answering
            let step = TikTok.Business.Path(api).tool
            Self.record(
                "TikTok.Business.Path.Tool.vboStatus(advertiserId:objectiveType:promotionType:placements:pixelId:appId:optimizationEvent:ios14QuotaType:appPromotionType:storeId:campaignAppProfilePageState:isSmartPerformanceCampaign:budgetOptimizeOn:campaignType:isAdvancedDedicatedCampaign:disableSkanCampaign:bidAlignType:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.tool.vboStatus(
                                TikTokBusinessContracts1.Tool.Request.VboStatusQuery(advertiserId: "7", objectiveType: objectiveType, promotionType: promotionType, placements: placements)
                            )
                        )
                    } catch {}
                },
                { do { Benchmark.consume(try await step.vboStatus(advertiserId: "7", objectiveType: objectiveType, promotionType: promotionType, placements: placements)) } catch {} }
            )
        }

        @Test
        func `Tool ContextualTag info`() {
            let contextualTagIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).tool.contextualTag
            Self.record(
                "TikTok.Business.Path.Tool.ContextualTag.info(advertiserId:contextualTagIds:)",
                within: {
                    do {
                        Benchmark.consume(try await api.tool.contextualTag.info(TikTokBusinessContracts1.Tool.ContextualTag.Request.InfoQuery(advertiserId: "7", contextualTagIds: contextualTagIds)))
                    } catch {}
                },
                { do { Benchmark.consume(try await step.info(advertiserId: "7", contextualTagIds: contextualTagIds)) } catch {} }
            )
        }

        @Test
        func `Tool Hashtag get`() {
            let keywordIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).tool.hashtag
            Self.record(
                "TikTok.Business.Path.Tool.Hashtag.get(advertiserId:keywordIds:)",
                within: { do { Benchmark.consume(try await api.tool.hashtag.get(TikTokBusinessContracts1.Tool.Hashtag.Request.GetQuery(advertiserId: "7", keywordIds: keywordIds))) } catch {} },
                { do { Benchmark.consume(try await step.get(advertiserId: "7", keywordIds: keywordIds)) } catch {} }
            )
        }

        @Test
        func `Tool Hashtag recommend`() {
            let keywords: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).tool.hashtag
            Self.record(
                "TikTok.Business.Path.Tool.Hashtag.recommend(advertiserId:keywords:operator:)",
                within: {
                    do { Benchmark.consume(try await api.tool.hashtag.recommend(TikTokBusinessContracts1.Tool.Hashtag.Request.RecommendQuery(advertiserId: "7", keywords: keywords))) } catch {}
                },
                { do { Benchmark.consume(try await step.recommend(advertiserId: "7", keywords: keywords)) } catch {} }
            )
        }

        @Test
        func `Tool Targeting list`() {
            let locationIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).tool.targeting
            Self.record(
                "TikTok.Business.Path.Tool.Targeting.list(advertiserId:locationIds:)",
                within: {
                    do { Benchmark.consume(try await api.tool.targeting.list(TikTokBusinessContracts1.Tool.Targeting.Request.ListQuery(advertiserId: "7", locationIds: locationIds))) } catch {}
                },
                { do { Benchmark.consume(try await step.list(advertiserId: "7", locationIds: locationIds)) } catch {} }
            )
        }

        @Test
        func `Blockedword check`() {
            let blockedWords: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).blockedword
            Self.record(
                "TikTok.Business.Path.Blockedword.check(advertiserId:blockedWords:)",
                within: { do { Benchmark.consume(try await api.blockedword.check(TikTokBusinessContracts2.Blockedword.Request.CheckQuery(advertiserId: "7", blockedWords: blockedWords))) } catch {} },
                { do { Benchmark.consume(try await step.check(advertiserId: "7", blockedWords: blockedWords)) } catch {} }
            )
        }

        @Test
        func `Dmp CustomAudience get`() {
            let customAudienceIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).dmp.customAudience
            Self.record(
                "TikTok.Business.Path.Dmp.CustomAudience.get(advertiserId:customAudienceIds:historySize:)",
                within: {
                    do {
                        Benchmark.consume(try await api.dmp.customAudience.get(TikTokBusinessContracts2.Dmp.CustomAudience.Request.GetQuery(advertiserId: "7", customAudienceIds: customAudienceIds)))
                    } catch {}
                },
                { do { Benchmark.consume(try await step.get(advertiserId: "7", customAudienceIds: customAudienceIds)) } catch {} }
            )
        }

        @Test
        func `Dmp CustomAudience Apply log`() {
            let customAudienceIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).dmp.customAudience.apply
            Self.record(
                "TikTok.Business.Path.Dmp.CustomAudience.Apply.log(advertiserId:customAudienceIds:page:pageSize:timezone:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.dmp.customAudience.apply.log(
                                TikTokBusinessContracts2.Dmp.CustomAudience.Apply.RequestValues.LogQuery(advertiserId: "7", customAudienceIds: customAudienceIds)
                            )
                        )
                    } catch {}
                },
                { do { Benchmark.consume(try await step.log(advertiserId: "7", customAudienceIds: customAudienceIds)) } catch {} }
            )
        }

        @Test
        func `GmvMax CustomAnchorVideoList get`() {
            let customAnchorVideoList: JSON.Text<[TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery.CustomAnchorVideoList]> = .init([.init(itemId: "7")])
            let api = Self.answering
            let step = TikTok.Business.Path(api).gmvMax.customAnchorVideoList
            Self.record(
                "TikTok.Business.Path.GmvMax.CustomAnchorVideoList.get(advertiserId:campaignCustomAnchorVideoId:customAnchorVideoList:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.gmvMax.customAnchorVideoList.get(
                                TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Request.GetQuery(advertiserId: 7, campaignCustomAnchorVideoId: 7, customAnchorVideoList: customAnchorVideoList)
                            )
                        )
                    } catch {}
                },
                { do { Benchmark.consume(try await step.get(advertiserId: 7, campaignCustomAnchorVideoId: 7, customAnchorVideoList: customAnchorVideoList)) } catch {} }
            )
        }

        @Test
        func `GmvMax OccupiedCustomShopAds list`() {
            let assetIds: JSON.Text<[String]> = .init(["7"])
            let occupiedAssetType: TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery.OccupiedAssetType = .shop
            let api = Self.answering
            let step = TikTok.Business.Path(api).gmvMax.occupiedCustomShopAds
            Self.record(
                "TikTok.Business.Path.GmvMax.OccupiedCustomShopAds.list(advertiserId:storeId:assetIds:occupiedAssetType:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.gmvMax.occupiedCustomShopAds.list(
                                TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.Request.ListQuery(advertiserId: "7", storeId: "7", assetIds: assetIds, occupiedAssetType: occupiedAssetType)
                            )
                        )
                    } catch {}
                },
                { do { Benchmark.consume(try await step.list(advertiserId: "7", storeId: "7", assetIds: assetIds, occupiedAssetType: occupiedAssetType)) } catch {} }
            )
        }

        @Test
        func `GmvMax Report get`() {
            let storeIds: JSON.Text<[String]> = .init(["7"])
            let dimensions: JSON.Text<[String]> = .init(["7"])
            let metrics: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).gmvMax.report
            Self.record(
                "TikTok.Business.Path.GmvMax.Report.get(advertiserId:storeIds:dimensions:metrics:startDate:endDate:enableTotalMetrics:filtering:sortField:sortType:page:pageSize:contextInfo:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.gmvMax.report.get(
                                TikTokBusinessContracts2.GmvMax.Report.Request.GetQuery(advertiserId: "7", storeIds: storeIds, dimensions: dimensions, metrics: metrics, startDate: "7", endDate: "7")
                            )
                        )
                    } catch {}
                },
                { do { Benchmark.consume(try await step.get(advertiserId: "7", storeIds: storeIds, dimensions: dimensions, metrics: metrics, startDate: "7", endDate: "7")) } catch {} }
            )
        }

        @Test
        func `Optimizer Rule get`() {
            let ruleIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).optimizer.rule
            Self.record(
                "TikTok.Business.Path.Optimizer.Rule.get(advertiserId:ruleIds:)",
                within: { do { Benchmark.consume(try await api.optimizer.rule.get(TikTokBusinessContracts2.Optimizer.Rule.Request.GetQuery(advertiserId: "7", ruleIds: ruleIds))) } catch {} },
                { do { Benchmark.consume(try await step.get(advertiserId: "7", ruleIds: ruleIds)) } catch {} }
            )
        }

        @Test
        func `Optimizer Rule Result get`() {
            let resultDetail: JSON.Text<[TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery.ResultDetail]> = .init([.init(execId: "7", ruleId: "7")])
            let api = Self.answering
            let step = TikTok.Business.Path(api).optimizer.rule.result
            Self.record(
                "TikTok.Business.Path.Optimizer.Rule.Result.get(advertiserId:resultDetail:lang:)",
                within: {
                    do {
                        Benchmark.consume(try await api.optimizer.rule.result.get(TikTokBusinessContracts2.Optimizer.Rule.Result.Request.GetQuery(advertiserId: "7", resultDetail: resultDetail)))
                    } catch {}
                },
                { do { Benchmark.consume(try await step.get(advertiserId: "7", resultDetail: resultDetail)) } catch {} }
            )
        }

        @Test
        func `SmartPlus Ad reviewInfo`() {
            let smartPlusAdIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).smartPlus.ad
            Self.record(
                "TikTok.Business.Path.SmartPlus.Ad.reviewInfo(advertiserId:smartPlusAdIds:extraInfoSetting:lang:contextInfo:)",
                within: {
                    do {
                        Benchmark.consume(try await api.smartPlus.ad.reviewInfo(TikTokBusinessContracts3.SmartPlus.Ad.Request.ReviewInfoQuery(advertiserId: "7", smartPlusAdIds: smartPlusAdIds)))
                    } catch {}
                },
                { do { Benchmark.consume(try await step.reviewInfo(advertiserId: "7", smartPlusAdIds: smartPlusAdIds)) } catch {} }
            )
        }

        @Test
        func `SmartPlus MaterialReport breakdown`() {
            let dimensions: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery.Dimensions]> = .init([.mainMaterialId])
            let startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate> = .init(text: "2026-12-28")
            let endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate> = .init(text: "2026-12-28")
            let api = Self.answering
            let step = TikTok.Business.Path(api).smartPlus.materialReport
            Self.record(
                "TikTok.Business.Path.SmartPlus.MaterialReport.breakdown(advertiserId:dimensions:startDate:endDate:metrics:filtering:sortField:sortType:page:pageSize:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.smartPlus.materialReport.breakdown(
                                TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.BreakdownQuery(advertiserId: "7", dimensions: dimensions, startDate: startDate, endDate: endDate)
                            )
                        )
                    } catch {}
                },
                { do { Benchmark.consume(try await step.breakdown(advertiserId: "7", dimensions: dimensions, startDate: startDate, endDate: endDate)) } catch {} }
            )
        }

        @Test
        func `SmartPlus MaterialReport overview`() {
            let dimensions: JSON.Text<[TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery.Dimensions]> = .init([.advertiserId])
            let api = Self.answering
            let step = TikTok.Business.Path(api).smartPlus.materialReport
            Self.record(
                "TikTok.Business.Path.SmartPlus.MaterialReport.overview(advertiserId:dimensions:metrics:startDate:endDate:queryLifetime:filtering:sortField:sortType:page:pageSize:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.smartPlus.materialReport.overview(TikTokBusinessContracts3.SmartPlus.MaterialReport.Request.OverviewQuery(advertiserId: "7", dimensions: dimensions))
                        )
                    } catch {}
                },
                { do { Benchmark.consume(try await step.overview(advertiserId: "7", dimensions: dimensions)) } catch {} }
            )
        }

        @Test
        func `SmartPlus Material reviewInfo`() {
            let adMaterialIds: JSON.Text<[String]> = .init(["7"])
            let api = Self.answering
            let step = TikTok.Business.Path(api).smartPlus.material
            Self.record(
                "TikTok.Business.Path.SmartPlus.Material.reviewInfo(advertiserId:adMaterialIds:extraInfoSetting:lang:contextInfo:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.smartPlus.material.reviewInfo(TikTokBusinessContracts3.SmartPlus.Material.Request.ReviewInfoQuery(advertiserId: "7", adMaterialIds: adMaterialIds))
                        )
                    } catch {}
                },
                { do { Benchmark.consume(try await step.reviewInfo(advertiserId: "7", adMaterialIds: adMaterialIds)) } catch {} }
            )
        }
    }
#endif
