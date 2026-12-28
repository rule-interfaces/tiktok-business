#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import TikTok_Business_Contracts_1

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Ad.Aco.MaterialStatus.Update.route) }
            Self.record("TikTokBusinessContracts1.Ad.Aco.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Ad.Aco.Create.route) }
            Self.record("TikTokBusinessContracts1.Ad.Aco.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Ad.Aco.Get.route) }
            Self.record("TikTokBusinessContracts1.Ad.Aco.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Ad.Aco.Update.route) }
            Self.record("TikTokBusinessContracts1.Ad.Status.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Ad.Status.Update.route) }
            Self.record("TikTokBusinessContracts1.Ad.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Ad.Create.route) }
            Self.record("TikTokBusinessContracts1.Ad.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Ad.Get.route) }
            Self.record("TikTokBusinessContracts1.Ad.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Ad.Update.route) }
            Self.record("TikTokBusinessContracts1.Adgroup.Status.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Adgroup.Status.Update.route) }
            Self.record("TikTokBusinessContracts1.Adgroup.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Adgroup.Create.route) }
            Self.record("TikTokBusinessContracts1.Adgroup.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Adgroup.Get.route) }
            Self.record("TikTokBusinessContracts1.Adgroup.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Adgroup.Update.route) }
            Self.record("TikTokBusinessContracts1.Adgroup.Quota.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Adgroup.Quota.route) }
            Self.record("TikTokBusinessContracts1.Advertiser.Balance.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Advertiser.Balance.Get.route) }
            Self.record("TikTokBusinessContracts1.Advertiser.Transaction.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Advertiser.Transaction.Get.route) }
            Self.record("TikTokBusinessContracts1.Advertiser.Info.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Advertiser.Info.route) }
            Self.record("TikTokBusinessContracts1.Advertiser.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Advertiser.Update.route) }
            Self.record("TikTokBusinessContracts1.Bc.Advertiser.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Advertiser.Create.route) }
            Self.record("TikTokBusinessContracts1.Bc.Account.Transaction.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Account.Transaction.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Asset.Admin.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Asset.Admin.Delete.route) }
            Self.record("TikTokBusinessContracts1.Bc.Asset.Admin.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Asset.Admin.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Asset.Member.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Asset.Member.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Asset.Partner.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Asset.Partner.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Asset.Assign.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Asset.Assign.route) }
            Self.record("TikTokBusinessContracts1.Bc.Asset.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Asset.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Asset.Unassign.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Asset.Unassign.route) }
            Self.record("TikTokBusinessContracts1.Bc.AssetGroup.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.AssetGroup.Create.route) }
            Self.record("TikTokBusinessContracts1.Bc.AssetGroup.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.AssetGroup.Delete.route) }
            Self.record("TikTokBusinessContracts1.Bc.AssetGroup.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.AssetGroup.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.AssetGroup.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.AssetGroup.List.route) }
            Self.record("TikTokBusinessContracts1.Bc.AssetGroup.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.AssetGroup.Update.route) }
            Self.record("TikTokBusinessContracts1.Bc.Balance.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Balance.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.BillingGroup.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.BillingGroup.Create.route) }
            Self.record("TikTokBusinessContracts1.Bc.BillingGroup.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.BillingGroup.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.BillingGroup.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.BillingGroup.Update.route) }
            Self.record("TikTokBusinessContracts1.Bc.Image.Upload.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Image.Upload.route) }
            Self.record("TikTokBusinessContracts1.Bc.Invoice.Unpaid.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Invoice.Unpaid.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Member.Assign.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Member.Assign.route) }
            Self.record("TikTokBusinessContracts1.Bc.Member.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Member.Delete.route) }
            Self.record("TikTokBusinessContracts1.Bc.Member.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Member.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Member.Invite.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Member.Invite.route) }
            Self.record("TikTokBusinessContracts1.Bc.Member.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Member.Update.route) }
            Self.record("TikTokBusinessContracts1.Bc.Partner.Asset.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Partner.Asset.Delete.route) }
            Self.record("TikTokBusinessContracts1.Bc.Partner.Asset.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Partner.Asset.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Partner.Add.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Partner.Add.route) }
            Self.record("TikTokBusinessContracts1.Bc.Partner.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Partner.Delete.route) }
            Self.record("TikTokBusinessContracts1.Bc.Partner.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Partner.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Pixel.Link.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Pixel.Link.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Pixel.Link.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Pixel.Link.Update.route) }
            Self.record("TikTokBusinessContracts1.Bc.Pixel.Transfer.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Pixel.Transfer.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("TikTokBusinessContracts1.Bc.Transaction.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Transaction.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Create.route) }
            Self.record("TikTokBusinessContracts1.Bc.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Get.route) }
            Self.record("TikTokBusinessContracts1.Bc.Transfer.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Bc.Transfer.route) }
            Self.record("TikTokBusinessContracts1.Campaign.Status.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.Status.Update.route) }
            Self.record("TikTokBusinessContracts1.Campaign.GmvMax.Session.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.GmvMax.Session.Create.route) }
            Self.record("TikTokBusinessContracts1.Campaign.GmvMax.Session.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.GmvMax.Session.Delete.route) }
            Self.record("TikTokBusinessContracts1.Campaign.GmvMax.Session.Get.route", expected: 4) { Benchmark.consume(TikTokBusinessContracts1.Campaign.GmvMax.Session.Get.route) }
            Self.record("TikTokBusinessContracts1.Campaign.GmvMax.Session.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.GmvMax.Session.List.route) }
            Self.record("TikTokBusinessContracts1.Campaign.GmvMax.Session.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.GmvMax.Session.Update.route) }
            Self.record("TikTokBusinessContracts1.Campaign.GmvMax.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.GmvMax.Create.route) }
            Self.record("TikTokBusinessContracts1.Campaign.GmvMax.Info.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.GmvMax.Info.route) }
            Self.record("TikTokBusinessContracts1.Campaign.GmvMax.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.GmvMax.Update.route) }
            Self.record("TikTokBusinessContracts1.Campaign.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.Create.route) }
            Self.record("TikTokBusinessContracts1.Campaign.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.Get.route) }
            Self.record("TikTokBusinessContracts1.Campaign.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Campaign.Update.route) }
            Self.record("TikTokBusinessContracts1.File.Image.Ad.Info.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.File.Image.Ad.Info.route) }
            Self.record("TikTokBusinessContracts1.File.Image.Ad.Upload.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.File.Image.Ad.Upload.route) }
            Self.record("TikTokBusinessContracts1.File.Video.Ad.Info.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.File.Video.Ad.Info.route) }
            Self.record("TikTokBusinessContracts1.File.Video.Ad.Search.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.File.Video.Ad.Search.route) }
            Self.record("TikTokBusinessContracts1.File.Video.Ad.Upload.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.File.Video.Ad.Upload.route) }
            Self.record("TikTokBusinessContracts1.Identity.Video.Info.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Identity.Video.Info.route) }
            Self.record("TikTokBusinessContracts1.Identity.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Identity.Create.route) }
            Self.record("TikTokBusinessContracts1.Identity.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Identity.Get.route) }
            Self.record("TikTokBusinessContracts1.Oauth2.Advertiser.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Oauth2.Advertiser.Get.route) }
            Self.record("TikTokBusinessContracts1.Oauth2.AccessToken.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Oauth2.AccessToken.route) }
            Self.record("TikTokBusinessContracts1.Pixel.Event.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Pixel.Event.Create.route) }
            Self.record("TikTokBusinessContracts1.Pixel.Event.Delete.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Pixel.Event.Delete.route) }
            Self.record("TikTokBusinessContracts1.Pixel.Event.Stats.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Pixel.Event.Stats.route) }
            Self.record("TikTokBusinessContracts1.Pixel.Event.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Pixel.Event.Update.route) }
            Self.record("TikTokBusinessContracts1.Pixel.Batch.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Pixel.Batch.route) }
            Self.record("TikTokBusinessContracts1.Pixel.Track.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Pixel.Track.route) }
            Self.record("TikTokBusinessContracts1.Pixel.Create.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Pixel.Create.route) }
            Self.record("TikTokBusinessContracts1.Pixel.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Pixel.List.route) }
            Self.record("TikTokBusinessContracts1.Pixel.Update.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Pixel.Update.route) }
            Self.record("TikTokBusinessContracts1.Tool.Diagnosis.Search.Health.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.Diagnosis.Search.Health.route) }
            Self.record("TikTokBusinessContracts1.Tool.InterestKeyword.Recommend.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts1.Tool.InterestKeyword.Recommend.route) }
            Self.record("TikTokBusinessContracts1.Tool.InterestKeyword.Get.route", expected: 5) { Benchmark.consume(TikTokBusinessContracts1.Tool.InterestKeyword.Get.route) }
            Self.record("TikTokBusinessContracts1.Tool.TargetingCategory.Recommend.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts1.Tool.TargetingCategory.Recommend.route) }
            Self.record("TikTokBusinessContracts1.Tool.Bid.Recommend.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.Bid.Recommend.route) }
            Self.record("TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Status.route", expected: 2) {
                Benchmark.consume(TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize.Status.route)
            }
            Self.record("TikTokBusinessContracts1.Tool.ContextualTag.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.ContextualTag.Get.route) }
            Self.record("TikTokBusinessContracts1.Tool.ContextualTag.Info.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.ContextualTag.Info.route) }
            Self.record("TikTokBusinessContracts1.Tool.Hashtag.Get.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.Hashtag.Get.route) }
            Self.record("TikTokBusinessContracts1.Tool.Hashtag.Recommend.route", expected: 4) { Benchmark.consume(TikTokBusinessContracts1.Tool.Hashtag.Recommend.route) }
            Self.record("TikTokBusinessContracts1.Tool.Targeting.Info.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.Targeting.Info.route) }
            Self.record("TikTokBusinessContracts1.Tool.Targeting.List.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.Targeting.List.route) }
            Self.record("TikTokBusinessContracts1.Tool.Targeting.Search.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.Targeting.Search.route) }
            Self.record("TikTokBusinessContracts1.Tool.DeviceModel.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.DeviceModel.route) }
            Self.record("TikTokBusinessContracts1.Tool.InterestCategory.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts1.Tool.InterestCategory.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("TikTokBusinessContracts1.Tool.Language.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.Language.route) }
            Self.record("TikTokBusinessContracts1.Tool.Region.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.Region.route) }
            Self.record("TikTokBusinessContracts1.Tool.ActionCategory.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.ActionCategory.route) }
            Self.record("TikTokBusinessContracts1.Tool.Carrier.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.Carrier.route) }
            Self.record("TikTokBusinessContracts1.Tool.OpenUrl.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.OpenUrl.route) }
            Self.record("TikTokBusinessContracts1.Tool.OsVersion.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.OsVersion.route) }
            Self.record("TikTokBusinessContracts1.Tool.PhoneRegionCode.route", expected: 3) { Benchmark.consume(TikTokBusinessContracts1.Tool.PhoneRegionCode.route) }
            Self.record("TikTokBusinessContracts1.Tool.Timezone.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.Timezone.route) }
            Self.record("TikTokBusinessContracts1.Tool.UrlValidate.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.UrlValidate.route) }
            Self.record("TikTokBusinessContracts1.Tool.VboStatus.route", expected: 2) { Benchmark.consume(TikTokBusinessContracts1.Tool.VboStatus.route) }
        }
    }
#endif
