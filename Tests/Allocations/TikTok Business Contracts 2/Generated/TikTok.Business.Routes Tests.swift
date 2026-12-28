#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import TikTok_Business_Contracts_2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TikTokBusinessContracts2.App.OptimizationEvent.Run.route", expected: 5) { Benchmark.consume(TikTokBusinessContracts2.App.OptimizationEvent.Run.route) }
            Self.record("TikTokBusinessContracts2.App.OptimizationEvent.Retargeting.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.App.OptimizationEvent.Retargeting.route) }
            Self.record("TikTokBusinessContracts2.App.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.App.Create.route) }
            Self.record("TikTokBusinessContracts2.App.Info.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.App.Info.route) }
            Self.record("TikTokBusinessContracts2.App.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.App.List.route) }
            Self.record("TikTokBusinessContracts2.App.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.App.Update.route) }
            Self.record("TikTokBusinessContracts2.Audience.Insight.Overlap.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Audience.Insight.Overlap.route) }
            Self.record("TikTokBusinessContracts2.Blockedword.Task.Check.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Blockedword.Task.Check.route) }
            Self.record("TikTokBusinessContracts2.Blockedword.Task.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Blockedword.Task.Create.route) }
            Self.record("TikTokBusinessContracts2.Blockedword.Check.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Blockedword.Check.route) }
            Self.record("TikTokBusinessContracts2.Blockedword.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Blockedword.Create.route) }
            Self.record("TikTokBusinessContracts2.Blockedword.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Blockedword.Delete.route) }
            Self.record("TikTokBusinessContracts2.Blockedword.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Blockedword.List.route) }
            Self.record("TikTokBusinessContracts2.Blockedword.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Blockedword.Update.route) }
            Self.record("TikTokBusinessContracts2.Catalog.AvailableCountry.Get.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.Catalog.AvailableCountry.Get.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Eventsource.Bind.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Eventsource.Bind.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Eventsource.Unbind.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Eventsource.Unbind.route) }
            Self.record("TikTokBusinessContracts2.Catalog.EventsourceBind.Get.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.Catalog.EventsourceBind.Get.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Feed.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Feed.Create.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Feed.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Feed.Delete.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Feed.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Feed.Get.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Feed.Log.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Feed.Log.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Feed.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Feed.Update.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Lexicon.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Lexicon.Get.route) }
            Self.record("TikTokBusinessContracts2.Catalog.LocationCurrency.Get.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.Catalog.LocationCurrency.Get.route) }
            Self.record("TikTokBusinessContracts2.Catalog.ProductValue.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.ProductValue.Delete.route) }
            Self.record("TikTokBusinessContracts2.Catalog.ProductValue.File.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.ProductValue.File.route) }
            Self.record("TikTokBusinessContracts2.Catalog.ProductValue.Log.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.ProductValue.Log.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Set.ProductValue.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Set.ProductValue.Get.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Set.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Set.Delete.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Set.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Set.Get.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Set.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Set.Update.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Video.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Video.Delete.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Video.File.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Video.File.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Video.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Video.Get.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Capitalize.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Capitalize.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Create.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Delete.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Get.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Overview.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Overview.route) }
            Self.record("TikTokBusinessContracts2.Catalog.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Catalog.Update.route) }
            Self.record("TikTokBusinessContracts2.Comment.Status.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Comment.Status.Update.route) }
            Self.record("TikTokBusinessContracts2.Comment.Task.Check.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Comment.Task.Check.route) }
            Self.record("TikTokBusinessContracts2.Comment.Task.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Comment.Task.Create.route) }
            Self.record("TikTokBusinessContracts2.Comment.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Comment.Delete.route) }
            Self.record("TikTokBusinessContracts2.Comment.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Comment.List.route) }
            Self.record("TikTokBusinessContracts2.Comment.Post.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Comment.Post.route) }
            Self.record("TikTokBusinessContracts2.Comment.Reference.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Comment.Reference.route) }
            Self.record("TikTokBusinessContracts2.Creative.Asset.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Creative.Asset.Delete.route) }
            Self.record("TikTokBusinessContracts2.Creative.Asset.Share.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Creative.Asset.Share.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("TikTokBusinessContracts2.Creative.Image.Edit.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Creative.Image.Edit.route) }
            Self.record("TikTokBusinessContracts2.Creative.Portfolio.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Creative.Portfolio.Create.route) }
            Self.record("TikTokBusinessContracts2.Creative.Portfolio.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Creative.Portfolio.Get.route) }
            Self.record("TikTokBusinessContracts2.Creative.Portfolio.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Creative.Portfolio.List.route) }
            Self.record("TikTokBusinessContracts2.Creative.ShareableLink.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Creative.ShareableLink.Create.route) }
            Self.record("TikTokBusinessContracts2.Creative.SmartText.Generate.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Creative.SmartText.Generate.route) }
            Self.record("TikTokBusinessContracts2.Discovery.Detail.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Discovery.Detail.route) }
            Self.record("TikTokBusinessContracts2.Discovery.TrendingList.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Discovery.TrendingList.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Run.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Run.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Log.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Apply.Log.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.File.Upload.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.File.Upload.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Create.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Lookalike.Update.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Rule.Create.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Share.Run.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Share.Run.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Share.Cancel.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Share.Cancel.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Share.Log.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Share.Log.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Create.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Delete.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Get.route", expected: 4) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Get.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.List.route", expected: 4) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.List.route) }
            Self.record("TikTokBusinessContracts2.Dmp.CustomAudience.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.CustomAudience.Update.route) }
            Self.record("TikTokBusinessContracts2.Dmp.SavedAudience.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.SavedAudience.Create.route) }
            Self.record("TikTokBusinessContracts2.Dmp.SavedAudience.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.SavedAudience.Delete.route) }
            Self.record("TikTokBusinessContracts2.Dmp.SavedAudience.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Dmp.SavedAudience.List.route) }
            Self.record("TikTokBusinessContracts2.GmvMax.Bid.Recommend.route", expected: 4) { Benchmark.consume(TikTokBusinessContracts2.GmvMax.Bid.Recommend.route) }
            Self.record("TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Get.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList.Get.route) }
            Self.record("TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Create.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Create.route) }
            Self.record("TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Get.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization.Get.route) }
            Self.record("TikTokBusinessContracts2.GmvMax.Identity.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.GmvMax.Identity.Get.route) }
            Self.record("TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.List.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds.List.route) }
            Self.record("TikTokBusinessContracts2.GmvMax.Report.Get.route", expected: 4) { Benchmark.consume(TikTokBusinessContracts2.GmvMax.Report.Get.route) }
            Self.record("TikTokBusinessContracts2.GmvMax.Store.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.GmvMax.Store.List.route) }
            Self.record("TikTokBusinessContracts2.GmvMax.Store.ShopAdUsageCheck.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.GmvMax.Store.ShopAdUsageCheck.route) }
            Self.record("TikTokBusinessContracts2.GmvMax.Video.Get.route", expected: 4) { Benchmark.consume(TikTokBusinessContracts2.GmvMax.Video.Get.route) }
            Self.record("TikTokBusinessContracts2.Offline.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Offline.Create.route) }
            Self.record("TikTokBusinessContracts2.Offline.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Offline.Delete.route) }
            Self.record("TikTokBusinessContracts2.Offline.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Offline.Get.route) }
            Self.record("TikTokBusinessContracts2.Offline.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Offline.Update.route) }
            Self.record("TikTokBusinessContracts2.Optimizer.Rule.Result.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Optimizer.Rule.Result.Get.route) }
            Self.record("TikTokBusinessContracts2.Optimizer.Rule.Result.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Optimizer.Rule.Result.List.route) }
            Self.record("TikTokBusinessContracts2.Optimizer.Rule.BatchBind.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Optimizer.Rule.BatchBind.route) }
            Self.record("TikTokBusinessContracts2.Optimizer.Rule.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Optimizer.Rule.Create.route) }
            Self.record("TikTokBusinessContracts2.Optimizer.Rule.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Optimizer.Rule.Get.route) }
            Self.record("TikTokBusinessContracts2.Optimizer.Rule.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Optimizer.Rule.List.route) }
            Self.record("TikTokBusinessContracts2.Optimizer.Rule.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts2.Optimizer.Rule.Update.route) }
            Self.record("TikTokBusinessContracts2.PangleAudiencePackage.Get.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.PangleAudiencePackage.Get.route) }
            Self.record("TikTokBusinessContracts2.PangleBlockList.Get.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.PangleBlockList.Get.route) }
            Self.record("TikTokBusinessContracts2.PangleBlockList.Update.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts2.PangleBlockList.Update.route) }
        }
    }
#endif
