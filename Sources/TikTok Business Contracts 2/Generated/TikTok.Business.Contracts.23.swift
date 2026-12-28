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

extension TikTokBusinessContracts2.Creative {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Portfolio: Portfolio.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TikTokBusinessContracts2.Creative.Portfolio.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Portfolio.Reply.Create
            func get(_ query: TikTokBusinessContracts2.Creative.Portfolio.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Portfolio.Reply.Get
            func list(_ query: TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Creative.Portfolio.Reply.List
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio: HTTP.Interface {}

extension TikTokBusinessContracts2.Creative.Portfolio.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/creative/portfolio/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Creative.Portfolio.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Creative.Portfolio.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Creative.Portfolio.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/creative/portfolio/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Creative.Portfolio.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Creative.Portfolio.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Creative.Portfolio.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/creative/portfolio/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Creative.Portfolio.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Creative.Portfolio.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio {
    public enum Request {}
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var portfolioContent: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent]
        public var creativePortfolioType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.CreativePortfolioType?

        public init(
            advertiserId: String,
            portfolioContent: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent],
            creativePortfolioType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.CreativePortfolioType? = nil
        ) {
            self.advertiserId = advertiserId
            self.portfolioContent = portfolioContent
            self.creativePortfolioType = creativePortfolioType
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var creativePortfolioId: String

        public init(advertiserId: String, creativePortfolioId: String) {
            self.advertiserId = advertiserId
            self.creativePortfolioId = creativePortfolioId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var filtering: JSON.Text<TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery.Filtering>?
        public var page: Int64?
        public var pageSize: Int64?

        public init(advertiserId: String, filtering: JSON.Text<TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery.Filtering>? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.advertiserId = advertiserId
            self.filtering = filtering
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Creative.Portfolio.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Creative.Portfolio.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Creative.Portfolio.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Creative.Portfolio.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Creative.Portfolio.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Creative.Portfolio.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Creative.Portfolio.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.CreativePortfolioType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "COUNTDOWN_STICKER": .countdownSticker
            case "CTA": .cta
            case "DESTINATION_CARD": .destinationCard
            case "DOWNLOAD_CARD": .downloadCard
            case "DYNAMIC_ADD_ON": .dynamicAddOn
            case "FLIGHT_CARD": .flightCard
            case "GESTURE": .gesture
            case "GIFTCODE_STICKER": .giftcodeSticker
            case "HOTEL_CARD": .hotelCard
            case "INVENTORY_CARD": .inventoryCard
            case "LIVE_REMINDER_COUNTDOWN_STICKER": .liveReminderCountdownSticker
            case "MEDIA_CARD": .mediaCard
            case "NON_CLICK_SUPER_LIKE": .nonClickSuperLike
            case "PREMIUM_BADGE": .premiumBadge
            case "PRODUCT_CARD": .productCard
            case "PRODUCT_INFO_CARD": .productInfoCard
            case "PRODUCT_SHOWCASE_TILE": .productShowcaseTile
            case "PRODUCT_TILE": .productTile
            case "REMINDER_COUNTDOWN_STICKER": .reminderCountdownSticker
            case "SHAKE_SURPRISE": .shakeSurprise
            case "SHOPIFY_PRODUCT_CARD": .shopifyProductCard
            case "STICKER": .sticker
            case "STORY_SELECTION": .storySelection
            case "SUPER_LIKE": .superLike
            case "WEB_INFO_CARD": .webInfoCard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .countdownSticker: "COUNTDOWN_STICKER"
        case .cta: "CTA"
        case .destinationCard: "DESTINATION_CARD"
        case .downloadCard: "DOWNLOAD_CARD"
        case .dynamicAddOn: "DYNAMIC_ADD_ON"
        case .flightCard: "FLIGHT_CARD"
        case .gesture: "GESTURE"
        case .giftcodeSticker: "GIFTCODE_STICKER"
        case .hotelCard: "HOTEL_CARD"
        case .inventoryCard: "INVENTORY_CARD"
        case .liveReminderCountdownSticker: "LIVE_REMINDER_COUNTDOWN_STICKER"
        case .mediaCard: "MEDIA_CARD"
        case .nonClickSuperLike: "NON_CLICK_SUPER_LIKE"
        case .premiumBadge: "PREMIUM_BADGE"
        case .productCard: "PRODUCT_CARD"
        case .productInfoCard: "PRODUCT_INFO_CARD"
        case .productShowcaseTile: "PRODUCT_SHOWCASE_TILE"
        case .productTile: "PRODUCT_TILE"
        case .reminderCountdownSticker: "REMINDER_COUNTDOWN_STICKER"
        case .shakeSurprise: "SHAKE_SURPRISE"
        case .shopifyProductCard: "SHOPIFY_PRODUCT_CARD"
        case .sticker: "STICKER"
        case .storySelection: "STORY_SELECTION"
        case .superLike: "SUPER_LIKE"
        case .webInfoCard: "WEB_INFO_CARD"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedInteractShape {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CURVE": .curve
            case "LINE": .line
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .curve: "CURVE"
        case .line: "LINE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedInteractType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLICK": .click
            case "SLIDE": .slide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .click: "CLICK"
        case .slide: "SLIDE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.CardTags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BRAND": .brand
            case "CATEGORY": .category
            case "DESC": .desc
            case "FREE_SHIPPING": .freeShipping
            case "MATERIAL": .material
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .brand: "BRAND"
        case .category: "CATEGORY"
        case .desc: "DESC"
        case .freeShipping: "FREE_SHIPPING"
        case .material: "MATERIAL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.DynamicFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DYNAMIC_CREATIVE": .dynamicCreative
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamicCreative: "DYNAMIC_CREATIVE"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.GestureType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLICK": .click
            case "CURVED_SLIDE": .curvedSlide
            case "STRAIGHT_SLIDE": .straightSlide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .click: "CLICK"
        case .curvedSlide: "CURVED_SLIDE"
        case .straightSlide: "STRAIGHT_SLIDE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_CODE": .authCode
            case "BC_AUTH_TT": .bcAuthTt
            case "BC_SELF_TT": .bcSelfTt
            case "CUSTOMIZED_USER": .customizedUser
            case "TT_USER": .ttUser
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authCode: "AUTH_CODE"
        case .bcAuthTt: "BC_AUTH_TT"
        case .bcSelfTt: "BC_SELF_TT"
        case .customizedUser: "CUSTOMIZED_USER"
        case .ttUser: "TT_USER"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.Layouts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_1": .type1
            case "TYPE_2": .type2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .type1: "TYPE_1"
        case .type2: "TYPE_2"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.PrimaryText {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM_LABEL": .customLabel
            case "DEALS": .deals
            case "GENRE": .genre
            case "NONE": .none
            case "RATING": .rating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customLabel: "CUSTOM_LABEL"
        case .deals: "DEALS"
        case .genre: "GENRE"
        case .none: "NONE"
        case .rating: "RATING"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.ProductSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CATALOG": .catalog
            case "SHOWCASE": .showcase
            case "STORE": .store
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .catalog: "CATALOG"
        case .showcase: "SHOWCASE"
        case .store: "STORE"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.ProductSpecificType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "CUSTOMIZED_PRODUCTS": .customizedProducts
            case "PRODUCT_SET": .productSet
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .customizedProducts: "CUSTOMIZED_PRODUCTS"
        case .productSet: "PRODUCT_SET"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.SecondaryText {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM_LABEL": .customLabel
            case "DEALS": .deals
            case "GENRE": .genre
            case "NONE": .none
            case "RATING": .rating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customLabel: "CUSTOM_LABEL"
        case .deals: "DEALS"
        case .genre: "GENRE"
        case .none: "NONE"
        case .rating: "RATING"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.Color {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORANGE": .orange
            case "BLACK": .black
            case "RED": .red
            case "BLUE": .blue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orange: "ORANGE"
        case .black: "BLACK"
        case .red: "RED"
        case .blue: "BLUE"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.Opacity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "0.7": ._07
            case "0.8": ._08
            case "0.9": ._09
            case "1": ._1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._07: "0.7"
        case ._08: "0.8"
        case ._09: "0.9"
        case ._1: "1"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.ReminderTime {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIVE_MINUTES_AFTER": .fiveMinutesAfter
            case "ONE_DAY_EARLIER": .oneDayEarlier
            case "ONE_HOUR_EARLIER": .oneHourEarlier
            case "ONE_MINUTE_AFTER": .oneMinuteAfter
            case "ONE_MINUTE_EARLIER": .oneMinuteEarlier
            case "TEN_MINUTES_AFTER": .tenMinutesAfter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fiveMinutesAfter: "FIVE_MINUTES_AFTER"
        case .oneDayEarlier: "ONE_DAY_EARLIER"
        case .oneHourEarlier: "ONE_HOUR_EARLIER"
        case .oneMinuteAfter: "ONE_MINUTE_AFTER"
        case .oneMinuteEarlier: "ONE_MINUTE_EARLIER"
        case .tenMinutesAfter: "TEN_MINUTES_AFTER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.Size {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "0.6": ._06
            case "0.7": ._07
            case "0.8": ._08
            case "0.9": ._09
            case "1": ._1
            case "1.1": ._11
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._06: "0.6"
        case ._07: "0.7"
        case ._08: "0.8"
        case ._09: "0.9"
        case ._1: "1"
        case ._11: "1.1"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.StickerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COUNTDOWN": .countdown
            case "GIFTCODE": .giftcode
            case "LIVE_REMINDER_COUNTDOWN": .liveReminderCountdown
            case "REMINDER_COUNTDOWN": .reminderCountdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .countdown: "COUNTDOWN"
        case .giftcode: "GIFTCODE"
        case .liveReminderCountdown: "LIVE_REMINDER_COUNTDOWN"
        case .reminderCountdown: "REMINDER_COUNTDOWN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam {
    public enum Color: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orange
        case black
        case red
        case blue
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam {
    public enum Opacity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _07
        case _08
        case _09
        case _1
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam {
    public enum ReminderTime: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fiveMinutesAfter
        case oneDayEarlier
        case oneHourEarlier
        case oneMinuteAfter
        case oneMinuteEarlier
        case tenMinutesAfter
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam {
    public enum Size: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _06
        case _07
        case _08
        case _09
        case _1
        case _11
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam {
    public enum StickerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case countdown
        case giftcode
        case liveReminderCountdown
        case reminderCountdown
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.Tags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CATEGORIES": .categories
            case "COMMENT_VOLUME": .commentVolume
            case "FILESIZE": .filesize
            case "RANKING": .ranking
            case "RATING": .rating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .categories: "CATEGORIES"
        case .commentVolume: "COMMENT_VOLUME"
        case .filesize: "FILESIZE"
        case .ranking: "RANKING"
        case .rating: "RATING"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.VerticalVideoStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CATALOG_UPLOADED_VIDEOS": .catalogUploadedVideos
            case "CATALOG_VIDEOS": .catalogVideos
            case "LIVE_STREAM": .liveStream
            case "SINGLE_VIDEO": .singleVideo
            case "UNSET": .unset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .catalogUploadedVideos: "CATALOG_UPLOADED_VIDEOS"
        case .catalogVideos: "CATALOG_VIDEOS"
        case .liveStream: "LIVE_STREAM"
        case .singleVideo: "SINGLE_VIDEO"
        case .unset: "UNSET"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedAudioInfo: Hashable, Sendable, JSON.Coded {
        public var videoId: String?

        public init(videoId: String? = nil) {
            self.videoId = videoId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedGestureIcon: Hashable, Sendable, JSON.Coded {
        public var imageId: String?

        public init(imageId: String? = nil) {
            self.imageId = imageId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedGestureImage: Hashable, Sendable, JSON.Coded {
        public var imageId: String?

        public init(imageId: String? = nil) {
            self.imageId = imageId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum AdvancedInteractShape: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case curve
        case line
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum AdvancedInteractType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case click
        case slide
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BadgeImageInfo: Hashable, Sendable, JSON.Coded {
        public var imageId: String?

        public init(imageId: String? = nil) {
            self.imageId = imageId
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BadgePosition: Hashable, Sendable, JSON.Coded {
        public var angle: Int64?
        public var positionX: Double?
        public var positionY: Double?

        public init(angle: Int64? = nil, positionX: Double? = nil, positionY: Double? = nil) {
            self.angle = angle
            self.positionX = positionX
            self.positionY = positionY
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum CardTags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case brand
        case category
        case desc
        case freeShipping
        case material
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum DynamicFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamicCreative
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum GestureType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case click
        case curvedSlide
        case straightSlide
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authCode
        case bcAuthTt
        case bcSelfTt
        case customizedUser
        case ttUser
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum Layouts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case type1
        case type2
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum PrimaryText: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customLabel
        case deals
        case genre
        case none
        case rating
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum ProductSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case catalog
        case showcase
        case store
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum ProductSpecificType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case customizedProducts
        case productSet
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum SecondaryText: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customLabel
        case deals
        case genre
        case none
        case rating
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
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

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlideDimension: Hashable, Sendable, JSON.Coded {
        public var dimensionHeight: Int64?
        public var dimensionWidth: Int64?

        public init(dimensionHeight: Int64? = nil, dimensionWidth: Int64? = nil) {
            self.dimensionHeight = dimensionHeight
            self.dimensionWidth = dimensionWidth
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StickerParam: Hashable, Sendable, JSON.Coded {
        public var color: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.Color
        public var title: String
        public var cutoffTime: String?
        public var displayAngle: Int64?
        public var giftcode: String?
        public var landingPageUrl: String?
        public var liveTiktokUserId: String?
        public var opacity: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.Opacity?
        public var positionX: Int64?
        public var positionY: Int64?
        public var predefinedPlacement: String?
        public var reminderTime: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.ReminderTime?
        public var size: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.Size?
        public var stickerType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.StickerType?

        public init(
            color: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.Color,
            title: String,
            cutoffTime: String? = nil,
            displayAngle: Int64? = nil,
            giftcode: String? = nil,
            landingPageUrl: String? = nil,
            liveTiktokUserId: String? = nil,
            opacity: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.Opacity? = nil,
            positionX: Int64? = nil,
            positionY: Int64? = nil,
            predefinedPlacement: String? = nil,
            reminderTime: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.ReminderTime? = nil,
            size: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.Size? = nil,
            stickerType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam.StickerType? = nil
        ) {
            self.color = color
            self.title = title
            self.cutoffTime = cutoffTime
            self.displayAngle = displayAngle
            self.giftcode = giftcode
            self.landingPageUrl = landingPageUrl
            self.liveTiktokUserId = liveTiktokUserId
            self.opacity = opacity
            self.positionX = positionX
            self.positionY = positionY
            self.predefinedPlacement = predefinedPlacement
            self.reminderTime = reminderTime
            self.size = size
            self.stickerType = stickerType
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum Tags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case categories
        case commentVolume
        case filesize
        case ranking
        case rating
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent {
    public enum VerticalVideoStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case catalogUploadedVideos
        case catalogVideos
        case liveStream
        case singleVideo
        case unset
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create {
    public enum CreativePortfolioType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case countdownSticker
        case cta
        case destinationCard
        case downloadCard
        case dynamicAddOn
        case flightCard
        case gesture
        case giftcodeSticker
        case hotelCard
        case inventoryCard
        case liveReminderCountdownSticker
        case mediaCard
        case nonClickSuperLike
        case premiumBadge
        case productCard
        case productInfoCard
        case productShowcaseTile
        case productTile
        case reminderCountdownSticker
        case shakeSurprise
        case shopifyProductCard
        case sticker
        case storySelection
        case superLike
        case webInfoCard
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortfolioContent: Hashable, Sendable, JSON.Coded {
        public var adText: String?
        public var advancedAudioInfo: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedAudioInfo?
        public var advancedGestureIcon: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedGestureIcon?
        public var advancedGestureImage: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedGestureImage?
        public var advancedInteractShape: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedInteractShape?
        public var advancedInteractType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedInteractType?
        public var appId: String?
        public var assetContent: String?
        public var assetIds: [String]?
        public var badgeImageInfo: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.BadgeImageInfo?
        public var badgePosition: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.BadgePosition?
        public var badgeShowTime: Int64?
        public var callToAction: String?
        public var callToActionText: String?
        public var cardImageIndex: Int64?
        public var cardShowPrice: Bool?
        public var cardTags: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.CardTags]?
        public var cardType: String?
        public var catalogAuthorizedBcId: String?
        public var catalogId: String?
        public var categoryLabel: String?
        public var countryCode: [String]?
        public var description: String?
        public var displayPriceEnabled: Bool?
        public var dynamicFormat: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.DynamicFormat?
        public var gestureType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.GestureType?
        public var identityAuthorizedBcId: String?
        public var identityId: String?
        public var identityType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.IdentityType?
        public var imageId: String?
        public var imageOptimizationEnabled: Bool?
        public var interactiveMusicId: String?
        public var itemGroupIds: [String]?
        public var layouts: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.Layouts]?
        public var mobileAppId: String?
        public var popUpWindowImageId: String?
        public var primaryText: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.PrimaryText?
        public var productSetId: String?
        public var productSource: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.ProductSource?
        public var productSpecificType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.ProductSpecificType?
        public var profileImage: String?
        public var secondaryText: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.SecondaryText?
        public var sellingPoints: [String]?
        public var showcaseProducts: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.ShowcaseProducts]?
        public var skuIds: [String]?
        public var slideDimension: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.SlideDimension?
        public var slideLength: Int64?
        public var stickerParam: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam?
        public var storeAuthorizedBcId: String?
        public var storeId: String?
        public var tags: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.Tags]?
        public var title: String?
        public var verticalVideoStrategy: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.VerticalVideoStrategy?

        @inline(never)
        public init(
            adText: String? = nil,
            advancedAudioInfo: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedAudioInfo? = nil,
            advancedGestureIcon: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedGestureIcon? = nil,
            advancedGestureImage: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedGestureImage? = nil,
            advancedInteractShape: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedInteractShape? = nil,
            advancedInteractType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.AdvancedInteractType? = nil,
            appId: String? = nil,
            assetContent: String? = nil,
            assetIds: [String]? = nil,
            badgeImageInfo: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.BadgeImageInfo? = nil,
            badgePosition: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.BadgePosition? = nil,
            badgeShowTime: Int64? = nil,
            callToAction: String? = nil,
            callToActionText: String? = nil,
            cardImageIndex: Int64? = nil,
            cardShowPrice: Bool? = nil,
            cardTags: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.CardTags]? = nil,
            cardType: String? = nil,
            catalogAuthorizedBcId: String? = nil,
            catalogId: String? = nil,
            categoryLabel: String? = nil,
            countryCode: [String]? = nil,
            description: String? = nil,
            displayPriceEnabled: Bool? = nil,
            dynamicFormat: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.DynamicFormat? = nil,
            gestureType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.GestureType? = nil,
            identityAuthorizedBcId: String? = nil,
            identityId: String? = nil,
            identityType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.IdentityType? = nil,
            imageId: String? = nil,
            imageOptimizationEnabled: Bool? = nil,
            interactiveMusicId: String? = nil,
            itemGroupIds: [String]? = nil,
            layouts: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.Layouts]? = nil,
            mobileAppId: String? = nil,
            popUpWindowImageId: String? = nil,
            primaryText: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.PrimaryText? = nil,
            productSetId: String? = nil,
            productSource: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.ProductSource? = nil,
            productSpecificType: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.ProductSpecificType? = nil,
            profileImage: String? = nil,
            secondaryText: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.SecondaryText? = nil,
            sellingPoints: [String]? = nil,
            showcaseProducts: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.ShowcaseProducts]? = nil,
            skuIds: [String]? = nil,
            slideDimension: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.SlideDimension? = nil,
            slideLength: Int64? = nil,
            stickerParam: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.StickerParam? = nil,
            storeAuthorizedBcId: String? = nil,
            storeId: String? = nil,
            tags: [TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.Tags]? = nil,
            title: String? = nil,
            verticalVideoStrategy: TikTokBusinessContracts2.Creative.Portfolio.Request.Create.PortfolioContent.VerticalVideoStrategy? = nil
        ) {
            self.adText = adText
            self.advancedAudioInfo = advancedAudioInfo
            self.advancedGestureIcon = advancedGestureIcon
            self.advancedGestureImage = advancedGestureImage
            self.advancedInteractShape = advancedInteractShape
            self.advancedInteractType = advancedInteractType
            self.appId = appId
            self.assetContent = assetContent
            self.assetIds = assetIds
            self.badgeImageInfo = badgeImageInfo
            self.badgePosition = badgePosition
            self.badgeShowTime = badgeShowTime
            self.callToAction = callToAction
            self.callToActionText = callToActionText
            self.cardImageIndex = cardImageIndex
            self.cardShowPrice = cardShowPrice
            self.cardTags = cardTags
            self.cardType = cardType
            self.catalogAuthorizedBcId = catalogAuthorizedBcId
            self.catalogId = catalogId
            self.categoryLabel = categoryLabel
            self.countryCode = countryCode
            self.description = description
            self.displayPriceEnabled = displayPriceEnabled
            self.dynamicFormat = dynamicFormat
            self.gestureType = gestureType
            self.identityAuthorizedBcId = identityAuthorizedBcId
            self.identityId = identityId
            self.identityType = identityType
            self.imageId = imageId
            self.imageOptimizationEnabled = imageOptimizationEnabled
            self.interactiveMusicId = interactiveMusicId
            self.itemGroupIds = itemGroupIds
            self.layouts = layouts
            self.mobileAppId = mobileAppId
            self.popUpWindowImageId = popUpWindowImageId
            self.primaryText = primaryText
            self.productSetId = productSetId
            self.productSource = productSource
            self.productSpecificType = productSpecificType
            self.profileImage = profileImage
            self.secondaryText = secondaryText
            self.sellingPoints = sellingPoints
            self.showcaseProducts = showcaseProducts
            self.skuIds = skuIds
            self.slideDimension = slideDimension
            self.slideLength = slideLength
            self.stickerParam = stickerParam
            self.storeAuthorizedBcId = storeAuthorizedBcId
            self.storeId = storeId
            self.tags = tags
            self.title = title
            self.verticalVideoStrategy = verticalVideoStrategy
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var creativePortfolioId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(creativePortfolioId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.creativePortfolioId = creativePortfolioId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var creativePortfolioId: JSON?
        public var creativePortfolioType: JSON?
        public var portfolioContent: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(creativePortfolioId: JSON? = nil, creativePortfolioType: JSON? = nil, portfolioContent: JSON? = nil, additional: [String: JSON] = [:]) {
            self.creativePortfolioId = creativePortfolioId
            self.creativePortfolioType = creativePortfolioType
            self.portfolioContent = portfolioContent
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery.Filtering.CreativePortfolioTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARD": .card
            case "COUNTDOWN_STICKER": .countdownSticker
            case "CTA": .cta
            case "DESTINATION_CARD": .destinationCard
            case "DOWNLOAD_CARD": .downloadCard
            case "FLIGHT_CARD": .flightCard
            case "GESTURE": .gesture
            case "GIFTCODE_STICKER": .giftcodeSticker
            case "HOTEL_CARD": .hotelCard
            case "INVENTORY_CARD": .inventoryCard
            case "LIVE_REMINDER_COUNTDOWN_STICKER": .liveReminderCountdownSticker
            case "MEDIA_CARD": .mediaCard
            case "PREMIUM_BADGE": .premiumBadge
            case "PRODUCT_CARD": .productCard
            case "PRODUCT_SHOWCASE_TILE": .productShowcaseTile
            case "PRODUCT_TILE": .productTile
            case "REMINDER_COUNTDOWN_STICKER": .reminderCountdownSticker
            case "SUPER_LIKE": .superLike
            case "WEB_INFO_CARD": .webInfoCard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "CARD"
        case .countdownSticker: "COUNTDOWN_STICKER"
        case .cta: "CTA"
        case .destinationCard: "DESTINATION_CARD"
        case .downloadCard: "DOWNLOAD_CARD"
        case .flightCard: "FLIGHT_CARD"
        case .gesture: "GESTURE"
        case .giftcodeSticker: "GIFTCODE_STICKER"
        case .hotelCard: "HOTEL_CARD"
        case .inventoryCard: "INVENTORY_CARD"
        case .liveReminderCountdownSticker: "LIVE_REMINDER_COUNTDOWN_STICKER"
        case .mediaCard: "MEDIA_CARD"
        case .premiumBadge: "PREMIUM_BADGE"
        case .productCard: "PRODUCT_CARD"
        case .productShowcaseTile: "PRODUCT_SHOWCASE_TILE"
        case .productTile: "PRODUCT_TILE"
        case .reminderCountdownSticker: "REMINDER_COUNTDOWN_STICKER"
        case .superLike: "SUPER_LIKE"
        case .webInfoCard: "WEB_INFO_CARD"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery.Filtering {
    public enum CreativePortfolioTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case countdownSticker
        case cta
        case destinationCard
        case downloadCard
        case flightCard
        case gesture
        case giftcodeSticker
        case hotelCard
        case inventoryCard
        case liveReminderCountdownSticker
        case mediaCard
        case premiumBadge
        case productCard
        case productShowcaseTile
        case productTile
        case reminderCountdownSticker
        case superLike
        case webInfoCard
        case other(String)
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filtering: Hashable, Sendable, JSON.Coded {
        public var creativePortfolioIds: [String]?
        public var creativePortfolioTypes: [TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery.Filtering.CreativePortfolioTypes]?

        public init(creativePortfolioIds: [String]? = nil, creativePortfolioTypes: [TikTokBusinessContracts2.Creative.Portfolio.Request.ListQuery.Filtering.CreativePortfolioTypes]? = nil) {
            self.creativePortfolioIds = creativePortfolioIds
            self.creativePortfolioTypes = creativePortfolioTypes
        }
    }
}

extension TikTokBusinessContracts2.Creative.Portfolio.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var creativePortfolios: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(creativePortfolios: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.creativePortfolios = creativePortfolios
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}
