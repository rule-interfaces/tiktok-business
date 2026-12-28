public import Form
public import Form_JSON
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import TikTok_Business_Types

extension TikTokBusinessContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ad: Ad.Interface, Sendable {
        public protocol Interface {
            var aco: TikTokBusinessContracts1.Ad.Aco { get }
            var status: TikTokBusinessContracts1.Ad.Status { get }
            func create(_ request: TikTokBusinessContracts1.Ad.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Reply.Create
            func get(_ query: TikTokBusinessContracts1.Ad.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Reply.Get
            func update(_ request: TikTokBusinessContracts1.Ad.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Ad: HTTP.Interface {}

extension TikTokBusinessContracts1.Ad.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/ad/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Ad.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Ad.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Ad.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Ad.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/ad/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Ad.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Ad.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Ad.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Ad.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/ad/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Ad.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Ad.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Ad.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Ad {
    public enum Request {}
}

extension TikTokBusinessContracts1.Ad.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var adgroupId: String
        public var advertiserId: String
        public var creatives: [TikTokBusinessContracts1.Ad.Request.Create.Creatives]

        public init(adgroupId: String, advertiserId: String, creatives: [TikTokBusinessContracts1.Ad.Request.Create.Creatives]) {
            self.adgroupId = adgroupId
            self.advertiserId = advertiserId
            self.creatives = creatives
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var filtering: JSON.Text<TikTokBusinessContracts1.Ad.Request.GetQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?
        public var fields: JSON.Text<[String]>?
        public var excludeFieldTypesInResponse: JSON.Text<[String]>?

        public init(
            advertiserId: String,
            filtering: JSON.Text<TikTokBusinessContracts1.Ad.Request.GetQuery.Filtering>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            fields: JSON.Text<[String]>? = nil,
            excludeFieldTypesInResponse: JSON.Text<[String]>? = nil
        ) {
            self.advertiserId = advertiserId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
            self.fields = fields
            self.excludeFieldTypesInResponse = excludeFieldTypesInResponse
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var adgroupId: String
        public var advertiserId: String
        public var creatives: [TikTokBusinessContracts1.Ad.Request.Update.Creatives]
        public var patchUpdate: Bool?

        public init(adgroupId: String, advertiserId: String, creatives: [TikTokBusinessContracts1.Ad.Request.Update.Creatives], patchUpdate: Bool? = nil) {
            self.adgroupId = adgroupId
            self.advertiserId = advertiserId
            self.creatives = creatives
            self.patchUpdate = patchUpdate
        }
    }
}

extension TikTokBusinessContracts1.Ad {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: JSON? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: JSON? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Ad.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: JSON? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Create.Creatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeeplinkUtmParams: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Create.Creatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisclaimerClickableTexts: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var url: String?

        public init(text: String? = nil, url: String? = nil) {
            self.text = text
            self.url = url
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Create.Creatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisclaimerText: Hashable, Sendable, JSON.Coded {
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Create.Creatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShowcaseProducts: Hashable, Sendable, JSON.Coded {
        public var catalogId: String?
        public var itemGroupId: String?
        public var storeId: String?

        public init(catalogId: String? = nil, itemGroupId: String? = nil, storeId: String? = nil) {
            self.catalogId = catalogId
            self.itemGroupId = itemGroupId
            self.storeId = storeId
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Create.Creatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UtmParams: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creatives: Hashable, Sendable, JSON.Coded {
        public var adFormat: String?
        public var adName: String?
        public var adText: String?
        public var adTexts: [String]?
        public var aigcDisclosureType: String?
        public var appName: String?
        public var autoDisclaimerTypes: [String]?
        public var autoMessageId: String?
        public var avatarIconWebUri: String?
        public var brandSafetyPostbidPartner: String?
        public var brandSafetyVastUrl: String?
        public var callToAction: String?
        public var callToActionId: String?
        public var cardId: String?
        public var carouselImageIndex: Int64?
        public var catalogId: String?
        public var clickTrackingUrl: String?
        public var cppUrl: String?
        public var creativeAuthorized: Bool?
        public var creativeType: String?
        public var darkPostStatus: String?
        public var deeplink: String?
        public var deeplinkFormatType: String?
        public var deeplinkType: String?
        public var deeplinkUtmParams: [TikTokBusinessContracts1.Ad.Request.Create.Creatives.DeeplinkUtmParams]?
        public var disclaimerClickableTexts: [TikTokBusinessContracts1.Ad.Request.Create.Creatives.DisclaimerClickableTexts]?
        public var disclaimerText: TikTokBusinessContracts1.Ad.Request.Create.Creatives.DisclaimerText?
        public var disclaimerType: String?
        public var displayName: String?
        public var dynamicDestination: String?
        public var dynamicFormat: String?
        public var endCardCta: String?
        public var fallbackType: String?
        public var identityAuthorizedBcId: String?
        public var identityId: String?
        public var identityType: String?
        public var imageIds: [String]?
        public var impressionTrackingUrl: String?
        public var instantProductPageUsed: Bool?
        public var itemDuetStatus: String?
        public var itemGroupIds: [String]?
        public var itemStitchStatus: String?
        public var landingPageUrl: String?
        public var musicId: String?
        public var operationStatus: String?
        public var pageId: Int64?
        public var pageImageIndex: Int64?
        public var phoneNumber: String?
        public var phoneRegionCallingCode: String?
        public var phoneRegionCode: String?
        public var playableUrl: String?
        public var productDisplayFieldList: [String]?
        public var productSetId: String?
        public var productSpecificType: String?
        public var promotionalMusicDisabled: Bool?
        public var scheduleId: String?
        public var shoppingAdsDeeplinkType: String?
        public var shoppingAdsFallbackType: String?
        public var shoppingAdsVideoPackageId: String?
        public var showcaseProducts: [TikTokBusinessContracts1.Ad.Request.Create.Creatives.ShowcaseProducts]?
        public var skuIds: [String]?
        public var tiktokItemId: String?
        public var tiktokPageCategory: String?
        public var trackingAppId: String?
        public var trackingMessageEventSetId: String?
        public var trackingOfflineEventSetIds: [String]?
        public var trackingPixelId: Int64?
        public var utmParams: [TikTokBusinessContracts1.Ad.Request.Create.Creatives.UtmParams]?
        public var vehicleIds: [String]?
        public var verticalVideoStrategy: String?
        public var videoId: String?
        public var videoViewTrackingUrl: String?
        public var viewabilityPostbidPartner: String?
        public var viewabilityVastUrl: String?

        @inline(never)
        public init(
            adFormat: String? = nil,
            adName: String? = nil,
            adText: String? = nil,
            adTexts: [String]? = nil,
            aigcDisclosureType: String? = nil,
            appName: String? = nil,
            autoDisclaimerTypes: [String]? = nil,
            autoMessageId: String? = nil,
            avatarIconWebUri: String? = nil,
            brandSafetyPostbidPartner: String? = nil,
            brandSafetyVastUrl: String? = nil,
            callToAction: String? = nil,
            callToActionId: String? = nil,
            cardId: String? = nil,
            carouselImageIndex: Int64? = nil,
            catalogId: String? = nil,
            clickTrackingUrl: String? = nil,
            cppUrl: String? = nil,
            creativeAuthorized: Bool? = nil,
            creativeType: String? = nil,
            darkPostStatus: String? = nil,
            deeplink: String? = nil,
            deeplinkFormatType: String? = nil,
            deeplinkType: String? = nil,
            deeplinkUtmParams: [TikTokBusinessContracts1.Ad.Request.Create.Creatives.DeeplinkUtmParams]? = nil,
            disclaimerClickableTexts: [TikTokBusinessContracts1.Ad.Request.Create.Creatives.DisclaimerClickableTexts]? = nil,
            disclaimerText: TikTokBusinessContracts1.Ad.Request.Create.Creatives.DisclaimerText? = nil,
            disclaimerType: String? = nil,
            displayName: String? = nil,
            dynamicDestination: String? = nil,
            dynamicFormat: String? = nil,
            endCardCta: String? = nil,
            fallbackType: String? = nil,
            identityAuthorizedBcId: String? = nil,
            identityId: String? = nil,
            identityType: String? = nil,
            imageIds: [String]? = nil,
            impressionTrackingUrl: String? = nil,
            instantProductPageUsed: Bool? = nil,
            itemDuetStatus: String? = nil,
            itemGroupIds: [String]? = nil,
            itemStitchStatus: String? = nil,
            landingPageUrl: String? = nil,
            musicId: String? = nil,
            operationStatus: String? = nil,
            pageId: Int64? = nil,
            pageImageIndex: Int64? = nil,
            phoneNumber: String? = nil,
            phoneRegionCallingCode: String? = nil,
            phoneRegionCode: String? = nil,
            playableUrl: String? = nil,
            productDisplayFieldList: [String]? = nil,
            productSetId: String? = nil,
            productSpecificType: String? = nil,
            promotionalMusicDisabled: Bool? = nil,
            scheduleId: String? = nil,
            shoppingAdsDeeplinkType: String? = nil,
            shoppingAdsFallbackType: String? = nil,
            shoppingAdsVideoPackageId: String? = nil,
            showcaseProducts: [TikTokBusinessContracts1.Ad.Request.Create.Creatives.ShowcaseProducts]? = nil,
            skuIds: [String]? = nil,
            tiktokItemId: String? = nil,
            tiktokPageCategory: String? = nil,
            trackingAppId: String? = nil,
            trackingMessageEventSetId: String? = nil,
            trackingOfflineEventSetIds: [String]? = nil,
            trackingPixelId: Int64? = nil,
            utmParams: [TikTokBusinessContracts1.Ad.Request.Create.Creatives.UtmParams]? = nil,
            vehicleIds: [String]? = nil,
            verticalVideoStrategy: String? = nil,
            videoId: String? = nil,
            videoViewTrackingUrl: String? = nil,
            viewabilityPostbidPartner: String? = nil,
            viewabilityVastUrl: String? = nil
        ) {
            self.adFormat = adFormat
            self.adName = adName
            self.adText = adText
            self.adTexts = adTexts
            self.aigcDisclosureType = aigcDisclosureType
            self.appName = appName
            self.autoDisclaimerTypes = autoDisclaimerTypes
            self.autoMessageId = autoMessageId
            self.avatarIconWebUri = avatarIconWebUri
            self.brandSafetyPostbidPartner = brandSafetyPostbidPartner
            self.brandSafetyVastUrl = brandSafetyVastUrl
            self.callToAction = callToAction
            self.callToActionId = callToActionId
            self.cardId = cardId
            self.carouselImageIndex = carouselImageIndex
            self.catalogId = catalogId
            self.clickTrackingUrl = clickTrackingUrl
            self.cppUrl = cppUrl
            self.creativeAuthorized = creativeAuthorized
            self.creativeType = creativeType
            self.darkPostStatus = darkPostStatus
            self.deeplink = deeplink
            self.deeplinkFormatType = deeplinkFormatType
            self.deeplinkType = deeplinkType
            self.deeplinkUtmParams = deeplinkUtmParams
            self.disclaimerClickableTexts = disclaimerClickableTexts
            self.disclaimerText = disclaimerText
            self.disclaimerType = disclaimerType
            self.displayName = displayName
            self.dynamicDestination = dynamicDestination
            self.dynamicFormat = dynamicFormat
            self.endCardCta = endCardCta
            self.fallbackType = fallbackType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityId = identityId
            self.identityType = identityType
            self.imageIds = imageIds
            self.impressionTrackingUrl = impressionTrackingUrl
            self.instantProductPageUsed = instantProductPageUsed
            self.itemDuetStatus = itemDuetStatus
            self.itemGroupIds = itemGroupIds
            self.itemStitchStatus = itemStitchStatus
            self.landingPageUrl = landingPageUrl
            self.musicId = musicId
            self.operationStatus = operationStatus
            self.pageId = pageId
            self.pageImageIndex = pageImageIndex
            self.phoneNumber = phoneNumber
            self.phoneRegionCallingCode = phoneRegionCallingCode
            self.phoneRegionCode = phoneRegionCode
            self.playableUrl = playableUrl
            self.productDisplayFieldList = productDisplayFieldList
            self.productSetId = productSetId
            self.productSpecificType = productSpecificType
            self.promotionalMusicDisabled = promotionalMusicDisabled
            self.scheduleId = scheduleId
            self.shoppingAdsDeeplinkType = shoppingAdsDeeplinkType
            self.shoppingAdsFallbackType = shoppingAdsFallbackType
            self.shoppingAdsVideoPackageId = shoppingAdsVideoPackageId
            self.showcaseProducts = showcaseProducts
            self.skuIds = skuIds
            self.tiktokItemId = tiktokItemId
            self.tiktokPageCategory = tiktokPageCategory
            self.trackingAppId = trackingAppId
            self.trackingMessageEventSetId = trackingMessageEventSetId
            self.trackingOfflineEventSetIds = trackingOfflineEventSetIds
            self.trackingPixelId = trackingPixelId
            self.utmParams = utmParams
            self.vehicleIds = vehicleIds
            self.verticalVideoStrategy = verticalVideoStrategy
            self.videoId = videoId
            self.videoViewTrackingUrl = videoViewTrackingUrl
            self.viewabilityPostbidPartner = viewabilityPostbidPartner
            self.viewabilityVastUrl = viewabilityVastUrl
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var adIds: [String]?
        public var adName: String?
        public var adgroupIds: [String]?
        public var buyingTypes: [String]?
        public var campaignIds: [String]?
        public var campaignSystemOrigins: [String]?
        public var creationFilterEndTime: String?
        public var creationFilterStartTime: String?
        public var creativeMaterialMode: String?
        public var destination: String?
        public var modifiedAfter: String?
        public var objectiveType: String?
        public var optimizationGoal: String?
        public var primaryStatus: String?
        public var secondaryStatus: String?

        public init(
            adIds: [String]? = nil,
            adName: String? = nil,
            adgroupIds: [String]? = nil,
            buyingTypes: [String]? = nil,
            campaignIds: [String]? = nil,
            campaignSystemOrigins: [String]? = nil,
            creationFilterEndTime: String? = nil,
            creationFilterStartTime: String? = nil,
            creativeMaterialMode: String? = nil,
            destination: String? = nil,
            modifiedAfter: String? = nil,
            objectiveType: String? = nil,
            optimizationGoal: String? = nil,
            primaryStatus: String? = nil,
            secondaryStatus: String? = nil
        ) {
            self.adIds = adIds
            self.adName = adName
            self.adgroupIds = adgroupIds
            self.buyingTypes = buyingTypes
            self.campaignIds = campaignIds
            self.campaignSystemOrigins = campaignSystemOrigins
            self.creationFilterEndTime = creationFilterEndTime
            self.creationFilterStartTime = creationFilterStartTime
            self.creativeMaterialMode = creativeMaterialMode
            self.destination = destination
            self.modifiedAfter = modifiedAfter
            self.objectiveType = objectiveType
            self.optimizationGoal = optimizationGoal
            self.primaryStatus = primaryStatus
            self.secondaryStatus = secondaryStatus
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Update.Creatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeeplinkUtmParams: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Update.Creatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisclaimerClickableTexts: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var url: String?

        public init(text: String? = nil, url: String? = nil) {
            self.text = text
            self.url = url
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Update.Creatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisclaimerText: Hashable, Sendable, JSON.Coded {
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Update.Creatives {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UtmParams: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension TikTokBusinessContracts1.Ad.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creatives: Hashable, Sendable, JSON.Coded {
        public var adFormat: String?
        public var adId: String?
        public var adName: String?
        public var adText: String?
        public var adTexts: [String]?
        public var aigcDisclosureType: String?
        public var appName: String?
        public var avatarIconWebUri: String?
        public var brandSafetyPostbidPartner: String?
        public var brandSafetyVastUrl: String?
        public var callToAction: String?
        public var callToActionId: String?
        public var cardId: String?
        public var carouselImageIndex: Int64?
        public var clickTrackingUrl: String?
        public var cppUrl: String?
        public var creativeAuthorized: Bool?
        public var creativeType: String?
        public var darkPostStatus: String?
        public var deeplink: String?
        public var deeplinkType: String?
        public var deeplinkUtmParams: [TikTokBusinessContracts1.Ad.Request.Update.Creatives.DeeplinkUtmParams]?
        public var disclaimerClickableTexts: [TikTokBusinessContracts1.Ad.Request.Update.Creatives.DisclaimerClickableTexts]?
        public var disclaimerText: TikTokBusinessContracts1.Ad.Request.Update.Creatives.DisclaimerText?
        public var disclaimerType: String?
        public var displayName: String?
        public var dynamicDestination: String?
        public var dynamicFormat: String?
        public var endCardCta: String?
        public var fallbackType: String?
        public var identityAuthorizedBcId: String?
        public var identityId: String?
        public var identityType: String?
        public var imageIds: [String]?
        public var impressionTrackingUrl: String?
        public var instantProductPageUsed: Bool?
        public var itemDuetStatus: String?
        public var itemGroupIds: [String]?
        public var itemStitchStatus: String?
        public var landingPageUrl: String?
        public var musicId: String?
        public var pageId: Int64?
        public var pageImageIndex: Int64?
        public var playableUrl: String?
        public var productSetId: String?
        public var productSpecificType: String?
        public var promotionalMusicDisabled: Bool?
        public var shoppingAdsDeeplinkType: String?
        public var shoppingAdsFallbackType: String?
        public var shoppingAdsVideoPackageId: String?
        public var skuIds: [String]?
        public var tiktokItemId: String?
        public var trackingAppId: String?
        public var trackingOfflineEventSetIds: [String]?
        public var trackingPixelId: Int64?
        public var utmParams: [TikTokBusinessContracts1.Ad.Request.Update.Creatives.UtmParams]?
        public var vastMoatEnabled: Bool?
        public var verticalVideoStrategy: String?
        public var videoId: String?
        public var videoViewTrackingUrl: String?
        public var viewabilityPostbidPartner: String?
        public var viewabilityVastUrl: String?

        @inline(never)
        public init(
            adFormat: String? = nil,
            adId: String? = nil,
            adName: String? = nil,
            adText: String? = nil,
            adTexts: [String]? = nil,
            aigcDisclosureType: String? = nil,
            appName: String? = nil,
            avatarIconWebUri: String? = nil,
            brandSafetyPostbidPartner: String? = nil,
            brandSafetyVastUrl: String? = nil,
            callToAction: String? = nil,
            callToActionId: String? = nil,
            cardId: String? = nil,
            carouselImageIndex: Int64? = nil,
            clickTrackingUrl: String? = nil,
            cppUrl: String? = nil,
            creativeAuthorized: Bool? = nil,
            creativeType: String? = nil,
            darkPostStatus: String? = nil,
            deeplink: String? = nil,
            deeplinkType: String? = nil,
            deeplinkUtmParams: [TikTokBusinessContracts1.Ad.Request.Update.Creatives.DeeplinkUtmParams]? = nil,
            disclaimerClickableTexts: [TikTokBusinessContracts1.Ad.Request.Update.Creatives.DisclaimerClickableTexts]? = nil,
            disclaimerText: TikTokBusinessContracts1.Ad.Request.Update.Creatives.DisclaimerText? = nil,
            disclaimerType: String? = nil,
            displayName: String? = nil,
            dynamicDestination: String? = nil,
            dynamicFormat: String? = nil,
            endCardCta: String? = nil,
            fallbackType: String? = nil,
            identityAuthorizedBcId: String? = nil,
            identityId: String? = nil,
            identityType: String? = nil,
            imageIds: [String]? = nil,
            impressionTrackingUrl: String? = nil,
            instantProductPageUsed: Bool? = nil,
            itemDuetStatus: String? = nil,
            itemGroupIds: [String]? = nil,
            itemStitchStatus: String? = nil,
            landingPageUrl: String? = nil,
            musicId: String? = nil,
            pageId: Int64? = nil,
            pageImageIndex: Int64? = nil,
            playableUrl: String? = nil,
            productSetId: String? = nil,
            productSpecificType: String? = nil,
            promotionalMusicDisabled: Bool? = nil,
            shoppingAdsDeeplinkType: String? = nil,
            shoppingAdsFallbackType: String? = nil,
            shoppingAdsVideoPackageId: String? = nil,
            skuIds: [String]? = nil,
            tiktokItemId: String? = nil,
            trackingAppId: String? = nil,
            trackingOfflineEventSetIds: [String]? = nil,
            trackingPixelId: Int64? = nil,
            utmParams: [TikTokBusinessContracts1.Ad.Request.Update.Creatives.UtmParams]? = nil,
            vastMoatEnabled: Bool? = nil,
            verticalVideoStrategy: String? = nil,
            videoId: String? = nil,
            videoViewTrackingUrl: String? = nil,
            viewabilityPostbidPartner: String? = nil,
            viewabilityVastUrl: String? = nil
        ) {
            self.adFormat = adFormat
            self.adId = adId
            self.adName = adName
            self.adText = adText
            self.adTexts = adTexts
            self.aigcDisclosureType = aigcDisclosureType
            self.appName = appName
            self.avatarIconWebUri = avatarIconWebUri
            self.brandSafetyPostbidPartner = brandSafetyPostbidPartner
            self.brandSafetyVastUrl = brandSafetyVastUrl
            self.callToAction = callToAction
            self.callToActionId = callToActionId
            self.cardId = cardId
            self.carouselImageIndex = carouselImageIndex
            self.clickTrackingUrl = clickTrackingUrl
            self.cppUrl = cppUrl
            self.creativeAuthorized = creativeAuthorized
            self.creativeType = creativeType
            self.darkPostStatus = darkPostStatus
            self.deeplink = deeplink
            self.deeplinkType = deeplinkType
            self.deeplinkUtmParams = deeplinkUtmParams
            self.disclaimerClickableTexts = disclaimerClickableTexts
            self.disclaimerText = disclaimerText
            self.disclaimerType = disclaimerType
            self.displayName = displayName
            self.dynamicDestination = dynamicDestination
            self.dynamicFormat = dynamicFormat
            self.endCardCta = endCardCta
            self.fallbackType = fallbackType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityId = identityId
            self.identityType = identityType
            self.imageIds = imageIds
            self.impressionTrackingUrl = impressionTrackingUrl
            self.instantProductPageUsed = instantProductPageUsed
            self.itemDuetStatus = itemDuetStatus
            self.itemGroupIds = itemGroupIds
            self.itemStitchStatus = itemStitchStatus
            self.landingPageUrl = landingPageUrl
            self.musicId = musicId
            self.pageId = pageId
            self.pageImageIndex = pageImageIndex
            self.playableUrl = playableUrl
            self.productSetId = productSetId
            self.productSpecificType = productSpecificType
            self.promotionalMusicDisabled = promotionalMusicDisabled
            self.shoppingAdsDeeplinkType = shoppingAdsDeeplinkType
            self.shoppingAdsFallbackType = shoppingAdsFallbackType
            self.shoppingAdsVideoPackageId = shoppingAdsVideoPackageId
            self.skuIds = skuIds
            self.tiktokItemId = tiktokItemId
            self.trackingAppId = trackingAppId
            self.trackingOfflineEventSetIds = trackingOfflineEventSetIds
            self.trackingPixelId = trackingPixelId
            self.utmParams = utmParams
            self.vastMoatEnabled = vastMoatEnabled
            self.verticalVideoStrategy = verticalVideoStrategy
            self.videoId = videoId
            self.videoViewTrackingUrl = videoViewTrackingUrl
            self.viewabilityPostbidPartner = viewabilityPostbidPartner
            self.viewabilityVastUrl = viewabilityVastUrl
        }
    }
}
