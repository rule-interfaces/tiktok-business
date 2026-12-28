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

extension TikTokBusinessContracts1.Ad {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aco: Aco.Interface, Sendable {
        public protocol Interface {
            var materialStatus: TikTokBusinessContracts1.Ad.Aco.MaterialStatus { get }
            func create(_ request: TikTokBusinessContracts1.Ad.Aco.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Aco.Reply.Create
            func get(_ query: TikTokBusinessContracts1.Ad.Aco.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Aco.Reply.Get
            func update(_ request: TikTokBusinessContracts1.Ad.Aco.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts1.Ad.Aco.Reply.Update
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco: HTTP.Interface {}

extension TikTokBusinessContracts1.Ad.Aco.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/ad/aco/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Ad.Aco.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Ad.Aco.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Ad.Aco.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/ad/aco/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts1.Ad.Aco.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Ad.Aco.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Ad.Aco.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/ad/aco/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts1.Ad.Aco.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts1.Ad.Aco.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts1.Ad.Aco.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts1.Ad.Aco {
    public enum Request {}
}

extension TikTokBusinessContracts1.Ad.Aco.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var adgroupId: String?
        public var avatarIconList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.AvatarIconList]?
        public var callToActionList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.CallToActionList]?
        public var cardList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.CardList]?
        public var commonMaterial: TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial?
        public var deeplinkList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.DeeplinkList]?
        public var displayNameList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.DisplayNameList]?
        public var landingPageUrls: [TikTokBusinessContracts1.Ad.Aco.Request.Create.LandingPageUrls]?
        public var mediaInfoList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList]?
        public var pageList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.PageList]?
        public var titleList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.TitleList]?

        public init(
            advertiserId: String,
            adgroupId: String? = nil,
            avatarIconList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.AvatarIconList]? = nil,
            callToActionList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.CallToActionList]? = nil,
            cardList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.CardList]? = nil,
            commonMaterial: TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial? = nil,
            deeplinkList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.DeeplinkList]? = nil,
            displayNameList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.DisplayNameList]? = nil,
            landingPageUrls: [TikTokBusinessContracts1.Ad.Aco.Request.Create.LandingPageUrls]? = nil,
            mediaInfoList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList]? = nil,
            pageList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.PageList]? = nil,
            titleList: [TikTokBusinessContracts1.Ad.Aco.Request.Create.TitleList]? = nil
        ) {
            self.advertiserId = advertiserId
            self.adgroupId = adgroupId
            self.avatarIconList = avatarIconList
            self.callToActionList = callToActionList
            self.cardList = cardList
            self.commonMaterial = commonMaterial
            self.deeplinkList = deeplinkList
            self.displayNameList = displayNameList
            self.landingPageUrls = landingPageUrls
            self.mediaInfoList = mediaInfoList
            self.pageList = pageList
            self.titleList = titleList
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var adgroupIds: JSON.Text<[String]>
        public var excludeFieldTypesInResponse: JSON.Text<[String]>?

        public init(advertiserId: String, adgroupIds: JSON.Text<[String]>, excludeFieldTypesInResponse: JSON.Text<[String]>? = nil) {
            self.advertiserId = advertiserId
            self.adgroupIds = adgroupIds
            self.excludeFieldTypesInResponse = excludeFieldTypesInResponse
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var adgroupId: String?
        public var avatarIconList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.AvatarIconList]?
        public var callToActionList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.CallToActionList]?
        public var cardList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.CardList]?
        public var commonMaterial: TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial?
        public var deeplinkList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.DeeplinkList]?
        public var displayNameList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.DisplayNameList]?
        public var landingPageUrls: [TikTokBusinessContracts1.Ad.Aco.Request.Update.LandingPageUrls]?
        public var mediaInfoList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList]?
        public var pageList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.PageList]?
        public var titleList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.TitleList]?

        public init(
            advertiserId: String,
            adgroupId: String? = nil,
            avatarIconList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.AvatarIconList]? = nil,
            callToActionList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.CallToActionList]? = nil,
            cardList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.CardList]? = nil,
            commonMaterial: TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial? = nil,
            deeplinkList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.DeeplinkList]? = nil,
            displayNameList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.DisplayNameList]? = nil,
            landingPageUrls: [TikTokBusinessContracts1.Ad.Aco.Request.Update.LandingPageUrls]? = nil,
            mediaInfoList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList]? = nil,
            pageList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.PageList]? = nil,
            titleList: [TikTokBusinessContracts1.Ad.Aco.Request.Update.TitleList]? = nil
        ) {
            self.advertiserId = advertiserId
            self.adgroupId = adgroupId
            self.avatarIconList = avatarIconList
            self.callToActionList = callToActionList
            self.cardList = cardList
            self.commonMaterial = commonMaterial
            self.deeplinkList = deeplinkList
            self.displayNameList = displayNameList
            self.landingPageUrls = landingPageUrls
            self.mediaInfoList = mediaInfoList
            self.pageList = pageList
            self.titleList = titleList
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco {
    public enum Reply {}
}

extension TikTokBusinessContracts1.Ad.Aco.Reply {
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

extension TikTokBusinessContracts1.Ad.Aco.Reply {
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

extension TikTokBusinessContracts1.Ad.Aco.Reply {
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

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.AvatarIconList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvatarIcon: Hashable, Sendable, JSON.Coded {
        public var webUri: String?

        public init(webUri: String? = nil) {
            self.webUri = webUri
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial.FallbackType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_INSTALL": .appInstall
            case "WEBSITE": .website
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appInstall: "APP_INSTALL"
        case .website: "WEBSITE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial {
    public enum FallbackType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appInstall
        case website
        case other(String)
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingInfo: Hashable, Sendable, JSON.Coded {
        public var clickTrackingUrls: [String]?
        public var impressionTrackingUrls: [String]?
        public var trackingAppId: String?
        public var trackingOfflineEventSetIds: [String]?
        public var trackingPixelId: String?
        public var vastMoatEnabled: Bool?

        public init(
            clickTrackingUrls: [String]? = nil,
            impressionTrackingUrls: [String]? = nil,
            trackingAppId: String? = nil,
            trackingOfflineEventSetIds: [String]? = nil,
            trackingPixelId: String? = nil,
            vastMoatEnabled: Bool? = nil
        ) {
            self.clickTrackingUrls = clickTrackingUrls
            self.impressionTrackingUrls = impressionTrackingUrls
            self.trackingAppId = trackingAppId
            self.trackingOfflineEventSetIds = trackingOfflineEventSetIds
            self.trackingPixelId = trackingPixelId
            self.vastMoatEnabled = vastMoatEnabled
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.DeeplinkList.DeeplinkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NORMAL": .normal
            case "DEFERRED_DEEPLINK": .deferredDeeplink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "NORMAL"
        case .deferredDeeplink: "DEFERRED_DEEPLINK"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.DeeplinkList {
    public enum DeeplinkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case deferredDeeplink
        case other(String)
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList.MediaInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageInfo: Hashable, Sendable, JSON.Coded {
        public var fileName: String?
        public var webUri: String?

        public init(fileName: String? = nil, webUri: String? = nil) {
            self.fileName = fileName
            self.webUri = webUri
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList.MediaInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoInfo: Hashable, Sendable, JSON.Coded {
        public var fileName: String?
        public var videoId: String?

        public init(fileName: String? = nil, videoId: String? = nil) {
            self.fileName = fileName
            self.videoId = videoId
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaInfo: Hashable, Sendable, JSON.Coded {
        public var identityId: String?
        public var identityType: String?
        public var imageInfo: [TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList.MediaInfo.ImageInfo]?
        public var tiktokItemId: String?
        public var videoInfo: TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList.MediaInfo.VideoInfo?

        public init(
            identityId: String? = nil,
            identityType: String? = nil,
            imageInfo: [TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList.MediaInfo.ImageInfo]? = nil,
            tiktokItemId: String? = nil,
            videoInfo: TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList.MediaInfo.VideoInfo? = nil
        ) {
            self.identityId = identityId
            self.identityType = identityType
            self.imageInfo = imageInfo
            self.tiktokItemId = tiktokItemId
            self.videoInfo = videoInfo
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvatarIconList: Hashable, Sendable, JSON.Coded {
        public var avatarIcon: TikTokBusinessContracts1.Ad.Aco.Request.Create.AvatarIconList.AvatarIcon?

        public init(avatarIcon: TikTokBusinessContracts1.Ad.Aco.Request.Create.AvatarIconList.AvatarIcon? = nil) {
            self.avatarIcon = avatarIcon
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallToActionList: Hashable, Sendable, JSON.Coded {
        public var callToAction: String?

        public init(callToAction: String? = nil) {
            self.callToAction = callToAction
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardList: Hashable, Sendable, JSON.Coded {
        public var cardId: String?

        public init(cardId: String? = nil) {
            self.cardId = cardId
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommonMaterial: Hashable, Sendable, JSON.Coded {
        public var adName: String?
        public var callToActionId: String?
        public var creativeAuthorized: Bool?
        public var fallbackType: TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial.FallbackType?
        public var identityId: String?
        public var identityType: TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial.IdentityType?
        public var isSmartCreative: Bool?
        public var playableUrl: String?
        public var trackingInfo: TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial.TrackingInfo?

        public init(
            adName: String? = nil,
            callToActionId: String? = nil,
            creativeAuthorized: Bool? = nil,
            fallbackType: TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial.FallbackType? = nil,
            identityId: String? = nil,
            identityType: TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial.IdentityType? = nil,
            isSmartCreative: Bool? = nil,
            playableUrl: String? = nil,
            trackingInfo: TikTokBusinessContracts1.Ad.Aco.Request.Create.CommonMaterial.TrackingInfo? = nil
        ) {
            self.adName = adName
            self.callToActionId = callToActionId
            self.creativeAuthorized = creativeAuthorized
            self.fallbackType = fallbackType
            self.identityId = identityId
            self.identityType = identityType
            self.isSmartCreative = isSmartCreative
            self.playableUrl = playableUrl
            self.trackingInfo = trackingInfo
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeeplinkList: Hashable, Sendable, JSON.Coded {
        public var deeplink: String?
        public var deeplinkType: TikTokBusinessContracts1.Ad.Aco.Request.Create.DeeplinkList.DeeplinkType?

        public init(deeplink: String? = nil, deeplinkType: TikTokBusinessContracts1.Ad.Aco.Request.Create.DeeplinkList.DeeplinkType? = nil) {
            self.deeplink = deeplink
            self.deeplinkType = deeplinkType
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayNameList: Hashable, Sendable, JSON.Coded {
        public var appName: String?
        public var landingPageName: String?

        public init(appName: String? = nil, landingPageName: String? = nil) {
            self.appName = appName
            self.landingPageName = landingPageName
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LandingPageUrls: Hashable, Sendable, JSON.Coded {
        public var landingPageUrl: String?

        public init(landingPageUrl: String? = nil) {
            self.landingPageUrl = landingPageUrl
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaInfoList: Hashable, Sendable, JSON.Coded {
        public var mediaInfo: TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList.MediaInfo?

        public init(mediaInfo: TikTokBusinessContracts1.Ad.Aco.Request.Create.MediaInfoList.MediaInfo? = nil) {
            self.mediaInfo = mediaInfo
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageList: Hashable, Sendable, JSON.Coded {
        public var pageId: String?

        public init(pageId: String? = nil) {
            self.pageId = pageId
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TitleList: Hashable, Sendable, JSON.Coded {
        public var title: String?

        public init(title: String? = nil) {
            self.title = title
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.AvatarIconList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvatarIcon: Hashable, Sendable, JSON.Coded {
        public var webUri: String?

        public init(webUri: String? = nil) {
            self.webUri = webUri
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial.FallbackType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_INSTALL": .appInstall
            case "WEBSITE": .website
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appInstall: "APP_INSTALL"
        case .website: "WEBSITE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "TT_USER": .ttUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .ttUser: "TT_USER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial {
    public enum FallbackType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appInstall
        case website
        case other(String)
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case ttUser
        case other(String)
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingInfo: Hashable, Sendable, JSON.Coded {
        public var clickTrackingUrls: [String]?
        public var impressionTrackingUrls: [String]?
        public var trackingAppId: String?
        public var trackingOfflineEventSetIds: [String]?
        public var trackingPixelId: String?
        public var vastMoatEnabled: Bool?

        public init(
            clickTrackingUrls: [String]? = nil,
            impressionTrackingUrls: [String]? = nil,
            trackingAppId: String? = nil,
            trackingOfflineEventSetIds: [String]? = nil,
            trackingPixelId: String? = nil,
            vastMoatEnabled: Bool? = nil
        ) {
            self.clickTrackingUrls = clickTrackingUrls
            self.impressionTrackingUrls = impressionTrackingUrls
            self.trackingAppId = trackingAppId
            self.trackingOfflineEventSetIds = trackingOfflineEventSetIds
            self.trackingPixelId = trackingPixelId
            self.vastMoatEnabled = vastMoatEnabled
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.DeeplinkList.DeeplinkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NORMAL": .normal
            case "DEFERRED_DEEPLINK": .deferredDeeplink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "NORMAL"
        case .deferredDeeplink: "DEFERRED_DEEPLINK"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.DeeplinkList {
    public enum DeeplinkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case deferredDeeplink
        case other(String)
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList.MediaInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageInfo: Hashable, Sendable, JSON.Coded {
        public var fileName: String?
        public var webUri: String?

        public init(fileName: String? = nil, webUri: String? = nil) {
            self.fileName = fileName
            self.webUri = webUri
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList.MediaInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoInfo: Hashable, Sendable, JSON.Coded {
        public var fileName: String?
        public var videoId: String?

        public init(fileName: String? = nil, videoId: String? = nil) {
            self.fileName = fileName
            self.videoId = videoId
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaInfo: Hashable, Sendable, JSON.Coded {
        public var identityId: String?
        public var identityType: String?
        public var imageInfo: [TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList.MediaInfo.ImageInfo]?
        public var tiktokItemId: String?
        public var videoInfo: TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList.MediaInfo.VideoInfo?

        public init(
            identityId: String? = nil,
            identityType: String? = nil,
            imageInfo: [TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList.MediaInfo.ImageInfo]? = nil,
            tiktokItemId: String? = nil,
            videoInfo: TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList.MediaInfo.VideoInfo? = nil
        ) {
            self.identityId = identityId
            self.identityType = identityType
            self.imageInfo = imageInfo
            self.tiktokItemId = tiktokItemId
            self.videoInfo = videoInfo
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvatarIconList: Hashable, Sendable, JSON.Coded {
        public var avatarIcon: TikTokBusinessContracts1.Ad.Aco.Request.Update.AvatarIconList.AvatarIcon?

        public init(avatarIcon: TikTokBusinessContracts1.Ad.Aco.Request.Update.AvatarIconList.AvatarIcon? = nil) {
            self.avatarIcon = avatarIcon
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallToActionList: Hashable, Sendable, JSON.Coded {
        public var callToAction: String?

        public init(callToAction: String? = nil) {
            self.callToAction = callToAction
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardList: Hashable, Sendable, JSON.Coded {
        public var cardId: String?

        public init(cardId: String? = nil) {
            self.cardId = cardId
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommonMaterial: Hashable, Sendable, JSON.Coded {
        public var adName: String?
        public var callToActionId: String?
        public var creativeAuthorized: Bool?
        public var fallbackType: TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial.FallbackType?
        public var identityId: String?
        public var identityType: TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial.IdentityType?
        public var isSmartCreative: Bool?
        public var playableUrl: String?
        public var trackingInfo: TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial.TrackingInfo?

        public init(
            adName: String? = nil,
            callToActionId: String? = nil,
            creativeAuthorized: Bool? = nil,
            fallbackType: TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial.FallbackType? = nil,
            identityId: String? = nil,
            identityType: TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial.IdentityType? = nil,
            isSmartCreative: Bool? = nil,
            playableUrl: String? = nil,
            trackingInfo: TikTokBusinessContracts1.Ad.Aco.Request.Update.CommonMaterial.TrackingInfo? = nil
        ) {
            self.adName = adName
            self.callToActionId = callToActionId
            self.creativeAuthorized = creativeAuthorized
            self.fallbackType = fallbackType
            self.identityId = identityId
            self.identityType = identityType
            self.isSmartCreative = isSmartCreative
            self.playableUrl = playableUrl
            self.trackingInfo = trackingInfo
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeeplinkList: Hashable, Sendable, JSON.Coded {
        public var deeplink: String?
        public var deeplinkType: TikTokBusinessContracts1.Ad.Aco.Request.Update.DeeplinkList.DeeplinkType?

        public init(deeplink: String? = nil, deeplinkType: TikTokBusinessContracts1.Ad.Aco.Request.Update.DeeplinkList.DeeplinkType? = nil) {
            self.deeplink = deeplink
            self.deeplinkType = deeplinkType
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisplayNameList: Hashable, Sendable, JSON.Coded {
        public var appName: String?
        public var landingPageName: String?

        public init(appName: String? = nil, landingPageName: String? = nil) {
            self.appName = appName
            self.landingPageName = landingPageName
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LandingPageUrls: Hashable, Sendable, JSON.Coded {
        public var landingPageUrl: String?

        public init(landingPageUrl: String? = nil) {
            self.landingPageUrl = landingPageUrl
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaInfoList: Hashable, Sendable, JSON.Coded {
        public var mediaInfo: TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList.MediaInfo?

        public init(mediaInfo: TikTokBusinessContracts1.Ad.Aco.Request.Update.MediaInfoList.MediaInfo? = nil) {
            self.mediaInfo = mediaInfo
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageList: Hashable, Sendable, JSON.Coded {
        public var pageId: String?

        public init(pageId: String? = nil) {
            self.pageId = pageId
        }
    }
}

extension TikTokBusinessContracts1.Ad.Aco.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TitleList: Hashable, Sendable, JSON.Coded {
        public var title: String?

        public init(title: String? = nil) {
            self.title = title
        }
    }
}
