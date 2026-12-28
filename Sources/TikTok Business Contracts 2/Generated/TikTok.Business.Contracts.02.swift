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

extension TikTokBusinessContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var optimizationEvent: TikTokBusinessContracts2.App.OptimizationEvent { get }
            func create(_ request: TikTokBusinessContracts2.App.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.Reply.Create
            func info(_ query: TikTokBusinessContracts2.App.Request.InfoQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.Reply.Info
            func list(_ query: TikTokBusinessContracts2.App.Request.ListQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.Reply.List
            func update(_ request: TikTokBusinessContracts2.App.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.App.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.App: HTTP.Interface {}

extension TikTokBusinessContracts2.App.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/app/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.App.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.App.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.App.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.App.Info: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/app/info"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.App.Request.InfoQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.App.Reply.Info.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.App.Reply.Info.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.App.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/app/list"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.App.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.App.Reply.List.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.App.Reply.List.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.App.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/app/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.App.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.App.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.App.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.App {
    public enum Request {}
}

extension TikTokBusinessContracts2.App.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var downloadUrl: String
        public var enableRetargeting: TikTokBusinessContracts2.App.Request.Create.EnableRetargeting?
        public var partner: TikTokBusinessContracts2.App.Request.Create.Partner?
        public var trackingUrl: TikTokBusinessContracts2.App.Request.Create.TrackingUrl?

        public init(
            advertiserId: String,
            downloadUrl: String,
            enableRetargeting: TikTokBusinessContracts2.App.Request.Create.EnableRetargeting? = nil,
            partner: TikTokBusinessContracts2.App.Request.Create.Partner? = nil,
            trackingUrl: TikTokBusinessContracts2.App.Request.Create.TrackingUrl? = nil
        ) {
            self.advertiserId = advertiserId
            self.downloadUrl = downloadUrl
            self.enableRetargeting = enableRetargeting
            self.partner = partner
            self.trackingUrl = trackingUrl
        }
    }
}

extension TikTokBusinessContracts2.App.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InfoQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var appId: String

        public init(advertiserId: String, appId: String) {
            self.advertiserId = advertiserId
            self.appId = appId
        }
    }
}

extension TikTokBusinessContracts2.App.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var advertiserId: String
        public var appPlatformIds: JSON.Text<[String]>?

        public init(advertiserId: String, appPlatformIds: JSON.Text<[String]>? = nil) {
            self.advertiserId = advertiserId
            self.appPlatformIds = appPlatformIds
        }
    }
}

extension TikTokBusinessContracts2.App.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var appId: String
        public var downloadUrl: String?
        public var enableRetargeting: TikTokBusinessContracts2.App.Request.Update.EnableRetargeting?
        public var partner: TikTokBusinessContracts2.App.Request.Update.Partner?
        public var platform: TikTokBusinessContracts2.App.Request.Update.Platform?
        public var trackingUrl: TikTokBusinessContracts2.App.Request.Update.TrackingUrl?

        public init(
            advertiserId: String,
            appId: String,
            downloadUrl: String? = nil,
            enableRetargeting: TikTokBusinessContracts2.App.Request.Update.EnableRetargeting? = nil,
            partner: TikTokBusinessContracts2.App.Request.Update.Partner? = nil,
            platform: TikTokBusinessContracts2.App.Request.Update.Platform? = nil,
            trackingUrl: TikTokBusinessContracts2.App.Request.Update.TrackingUrl? = nil
        ) {
            self.advertiserId = advertiserId
            self.appId = appId
            self.downloadUrl = downloadUrl
            self.enableRetargeting = enableRetargeting
            self.partner = partner
            self.platform = platform
            self.trackingUrl = trackingUrl
        }
    }
}

extension TikTokBusinessContracts2.App {
    public enum Reply {}
}

extension TikTokBusinessContracts2.App.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.App.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.App.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.App.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Info: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.App.Reply.Info.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.App.Reply.Info.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.App.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.App.Reply.List.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.App.Reply.List.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.App.Reply {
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

extension TikTokBusinessContracts2.App.Request.Create.EnableRetargeting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RETARGETING": .retargeting
            case "NON_RETARGETING": .nonRetargeting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .retargeting: "RETARGETING"
        case .nonRetargeting: "NON_RETARGETING"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.App.Request.Create.Partner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AdBrix": .adBrix
            case "Adform": .adform
            case "Adjust": .adjust
            case "Adzcore": .adzcore
            case "AppAdforce": .appAdforce
            case "AppLink": .appLink
            case "AppMetrica": .appMetrica
            case "AppsFlyer": .appsFlyer
            case "BASE": .base
            case "BigCommerce": .bigCommerce
            case "Cafe24": .cafe24
            case "Cinarra": .cinarra
            case "Dentsu": .dentsu
            case "DoubleClick": .doubleClick
            case "ECWID": .ecwid
            case "FlashTalking": .flashTalking
            case "Huangbaoche": .huangbaoche
            case "Kantar": .kantar
            case "Kochava": .kochava
            case "Lazada": .lazada
            case "LeadBolt": .leadBolt
            case "Macromil": .macromil
            case "Magento": .magento
            case "Metaps": .metaps
            case "Nielsen": .nielsen
            case "OpenCart": .openCart
            case "Other": .other
            case "Placed_powered_by_Foursquare": .placedPoweredByFoursquare
            case "PrestaShop": .prestaShop
            case "SHOPLINE": .shopline
            case "Salesforce": .salesforce
            case "ServingsSys": .servingsSys
            case "Shopify": .shopify
            case "Singular": .singular
            case "Square": .square
            case "Tenjin": .tenjin
            case "Testee": .testee
            case "TikTokCustomInstantPage": .tikTokCustomInstantPage
            case "TikTokEC1PSeller": .tikTokEc1PSeller
            case "TikTokEC3PStore": .tikTokEc3PStore
            case "TikTokLeadAd": .tikTokLeadAd
            case "TlnkIo": .tlnkIo
            case "Vidoadsplus": .vidoadsplus
            case "Weborama": .weborama
            case "WooCommerce": .wooCommerce
            case "doubleverify": .doubleverify
            case "myTracker": .myTracker
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adBrix: "AdBrix"
        case .adform: "Adform"
        case .adjust: "Adjust"
        case .adzcore: "Adzcore"
        case .appAdforce: "AppAdforce"
        case .appLink: "AppLink"
        case .appMetrica: "AppMetrica"
        case .appsFlyer: "AppsFlyer"
        case .base: "BASE"
        case .bigCommerce: "BigCommerce"
        case .cafe24: "Cafe24"
        case .cinarra: "Cinarra"
        case .dentsu: "Dentsu"
        case .doubleClick: "DoubleClick"
        case .ecwid: "ECWID"
        case .flashTalking: "FlashTalking"
        case .huangbaoche: "Huangbaoche"
        case .kantar: "Kantar"
        case .kochava: "Kochava"
        case .lazada: "Lazada"
        case .leadBolt: "LeadBolt"
        case .macromil: "Macromil"
        case .magento: "Magento"
        case .metaps: "Metaps"
        case .nielsen: "Nielsen"
        case .openCart: "OpenCart"
        case .other: "Other"
        case .placedPoweredByFoursquare: "Placed_powered_by_Foursquare"
        case .prestaShop: "PrestaShop"
        case .shopline: "SHOPLINE"
        case .salesforce: "Salesforce"
        case .servingsSys: "ServingsSys"
        case .shopify: "Shopify"
        case .singular: "Singular"
        case .square: "Square"
        case .tenjin: "Tenjin"
        case .testee: "Testee"
        case .tikTokCustomInstantPage: "TikTokCustomInstantPage"
        case .tikTokEc1PSeller: "TikTokEC1PSeller"
        case .tikTokEc3PStore: "TikTokEC3PStore"
        case .tikTokLeadAd: "TikTokLeadAd"
        case .tlnkIo: "TlnkIo"
        case .vidoadsplus: "Vidoadsplus"
        case .weborama: "Weborama"
        case .wooCommerce: "WooCommerce"
        case .doubleverify: "doubleverify"
        case .myTracker: "myTracker"
        case .otherValue(let value): value
        }
    }
}

extension TikTokBusinessContracts2.App.Request.Create {
    public enum EnableRetargeting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retargeting
        case nonRetargeting
        case other(String)
    }
}

extension TikTokBusinessContracts2.App.Request.Create {
    public enum Partner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adBrix
        case adform
        case adjust
        case adzcore
        case appAdforce
        case appLink
        case appMetrica
        case appsFlyer
        case base
        case bigCommerce
        case cafe24
        case cinarra
        case dentsu
        case doubleClick
        case ecwid
        case flashTalking
        case huangbaoche
        case kantar
        case kochava
        case lazada
        case leadBolt
        case macromil
        case magento
        case metaps
        case nielsen
        case openCart
        case other
        case placedPoweredByFoursquare
        case prestaShop
        case shopline
        case salesforce
        case servingsSys
        case shopify
        case singular
        case square
        case tenjin
        case testee
        case tikTokCustomInstantPage
        case tikTokEc1PSeller
        case tikTokEc3PStore
        case tikTokLeadAd
        case tlnkIo
        case vidoadsplus
        case weborama
        case wooCommerce
        case doubleverify
        case myTracker
        case otherValue(String)
    }
}

extension TikTokBusinessContracts2.App.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingUrl: Hashable, Sendable, JSON.Coded {
        public var clickUrl: String?
        public var impressionUrl: String?
        public var retargetingClickUrl: String?
        public var retargetingImpressionUrl: String?

        public init(clickUrl: String? = nil, impressionUrl: String? = nil, retargetingClickUrl: String? = nil, retargetingImpressionUrl: String? = nil) {
            self.clickUrl = clickUrl
            self.impressionUrl = impressionUrl
            self.retargetingClickUrl = retargetingClickUrl
            self.retargetingImpressionUrl = retargetingImpressionUrl
        }
    }
}

extension TikTokBusinessContracts2.App.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var appId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(appId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.appId = appId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.App.Reply.Info {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var app: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(app: JSON? = nil, additional: [String: JSON] = [:]) {
            self.app = app
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.App.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var apps: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(apps: JSON? = nil, additional: [String: JSON] = [:]) {
            self.apps = apps
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.App.Request.Update.EnableRetargeting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RETARGETING": .retargeting
            case "NON_RETARGETING": .nonRetargeting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .retargeting: "RETARGETING"
        case .nonRetargeting: "NON_RETARGETING"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.App.Request.Update.Partner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AdBrix": .adBrix
            case "Adform": .adform
            case "Adjust": .adjust
            case "Adobe": .adobe
            case "AdobeRTCDP": .adobeRtcdp
            case "Adzcore": .adzcore
            case "Amperity": .amperity
            case "AnyTrack": .anyTrack
            case "AppAdforce": .appAdforce
            case "AppLink": .appLink
            case "AppMetrica": .appMetrica
            case "AppsFlyer": .appsFlyer
            case "Apptrian": .apptrian
            case "Ayomakan": .ayomakan
            case "BASE": .base
            case "BigCommerce": .bigCommerce
            case "Bird": .bird
            case "Blip": .blip
            case "Blotout": .blotout
            case "CTMDefault": .ctmDefault
            case "Cafe24": .cafe24
            case "Capico": .capico
            case "Chatcone": .chatcone
            case "Cheq": .cheq
            case "Cinarra": .cinarra
            case "CommandersAct": .commandersAct
            case "ConversionLiftStudy": .conversionLiftStudy
            case "DataHash": .dataHash
            case "Dentsu": .dentsu
            case "Desty": .desty
            case "DoubleClick": .doubleClick
            case "Driftrock": .driftrock
            case "ECWID": .ecwid
            case "ECWID_RESELLER": .ecwidReseller
            case "Elevar": .elevar
            case "Eventbrite": .eventbrite
            case "EventsAPIGateway": .eventsApiGateway
            case "Fandango": .fandango
            case "FlashTalking": .flashTalking
            case "FutureShop": .futureShop
            case "Gamesight": .gamesight
            case "GoogleSheet": .googleSheet
            case "GoogleTagManagerClient": .googleTagManagerClient
            case "GoogleTagManagerServer": .googleTagManagerServer
            case "Grivy": .grivy
            case "Habu": .habu
            case "Halosis": .halosis
            case "Haravan": .haravan
            case "HiPlatform": .hiPlatform
            case "Hightouch": .hightouch
            case "Huangbaoche": .huangbaoche
            case "HubSpot": .hubSpot
            case "Journify": .journify
            case "Kantar": .kantar
            case "Kargo": .kargo
            case "Kochava": .kochava
            case "KopiKenangan": .kopiKenangan
            case "Kyte": .kyte
            case "LadiPage": .ladiPage
            case "Lazada": .lazada
            case "LeadBolt": .leadBolt
            case "LeadCenterCSV": .leadCenterCsv
            case "Lifesight": .lifesight
            case "LiveRamp": .liveRamp
            case "MParticle": .mParticle
            case "Macromil": .macromil
            case "Magento": .magento
            case "ManyChat": .manyChat
            case "Marketo": .marketo
            case "MercadoShops": .mercadoShops
            case "Merkle": .merkle
            case "MetaRouter": .metaRouter
            case "Metaps": .metaps
            case "Nielsen": .nielsen
            case "Nuvemshop": .nuvemshop
            case "OhoChat": .ohoChat
            case "OneChatAi": .oneChatAi
            case "OpenCart": .openCart
            case "Other": .other
            case "PMG": .pmg
            case "Pancake": .pancake
            case "Placed_powered_by_Foursquare": .placedPoweredByFoursquare
            case "PrestaShop": .prestaShop
            case "Qiscus": .qiscus
            case "Qontak": .qontak
            case "RespondIo": .respondIo
            case "RudderStack": .rudderStack
            case "SHOPLINE": .shopline
            case "Salesforce": .salesforce
            case "SalesforceMarketingCloud": .salesforceMarketingCloud
            case "Sapo": .sapo
            case "Segment": .segment
            case "ServingsSys": .servingsSys
            case "Shift4Shop": .shift4Shop
            case "Shopify": .shopify
            case "Shoplazza": .shoplazza
            case "Shopware": .shopware
            case "SignalSight": .signalSight
            case "Singoo": .singoo
            case "SingooCloud": .singooCloud
            case "Singular": .singular
            case "Square": .square
            case "Tealium": .tealium
            case "Tenjin": .tenjin
            case "Testee": .testee
            case "Ticketmaster": .ticketmaster
            case "Tiendanube": .tiendanube
            case "TikTokAppAPI": .tikTokAppApi
            case "TikTokBusinessSDK": .tikTokBusinessSdk
            case "TikTokCustomInstantPage": .tikTokCustomInstantPage
            case "TikTokEC1PSeller": .tikTokEc1PSeller
            case "TikTokEC3PStore": .tikTokEc3PStore
            case "TikTokLeadAd": .tikTokLeadAd
            case "TlnkIo": .tlnkIo
            case "TomoroCoffee": .tomoroCoffee
            case "Tray": .tray
            case "TripleWhale": .tripleWhale
            case "VTEX": .vtex
            case "Vidoadsplus": .vidoadsplus
            case "Weborama": .weborama
            case "Wix": .wix
            case "WooCommerce": .wooCommerce
            case "WordPress": .wordPress
            case "ZZG": .zzg
            case "Zapier": .zapier
            case "Zoho": .zoho
            case "Zwiz": .zwiz
            case "doubleverify": .doubleverify
            case "lojaintegrada": .lojaintegrada
            case "myTracker": .myTracker
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adBrix: "AdBrix"
        case .adform: "Adform"
        case .adjust: "Adjust"
        case .adobe: "Adobe"
        case .adobeRtcdp: "AdobeRTCDP"
        case .adzcore: "Adzcore"
        case .amperity: "Amperity"
        case .anyTrack: "AnyTrack"
        case .appAdforce: "AppAdforce"
        case .appLink: "AppLink"
        case .appMetrica: "AppMetrica"
        case .appsFlyer: "AppsFlyer"
        case .apptrian: "Apptrian"
        case .ayomakan: "Ayomakan"
        case .base: "BASE"
        case .bigCommerce: "BigCommerce"
        case .bird: "Bird"
        case .blip: "Blip"
        case .blotout: "Blotout"
        case .ctmDefault: "CTMDefault"
        case .cafe24: "Cafe24"
        case .capico: "Capico"
        case .chatcone: "Chatcone"
        case .cheq: "Cheq"
        case .cinarra: "Cinarra"
        case .commandersAct: "CommandersAct"
        case .conversionLiftStudy: "ConversionLiftStudy"
        case .dataHash: "DataHash"
        case .dentsu: "Dentsu"
        case .desty: "Desty"
        case .doubleClick: "DoubleClick"
        case .driftrock: "Driftrock"
        case .ecwid: "ECWID"
        case .ecwidReseller: "ECWID_RESELLER"
        case .elevar: "Elevar"
        case .eventbrite: "Eventbrite"
        case .eventsApiGateway: "EventsAPIGateway"
        case .fandango: "Fandango"
        case .flashTalking: "FlashTalking"
        case .futureShop: "FutureShop"
        case .gamesight: "Gamesight"
        case .googleSheet: "GoogleSheet"
        case .googleTagManagerClient: "GoogleTagManagerClient"
        case .googleTagManagerServer: "GoogleTagManagerServer"
        case .grivy: "Grivy"
        case .habu: "Habu"
        case .halosis: "Halosis"
        case .haravan: "Haravan"
        case .hiPlatform: "HiPlatform"
        case .hightouch: "Hightouch"
        case .huangbaoche: "Huangbaoche"
        case .hubSpot: "HubSpot"
        case .journify: "Journify"
        case .kantar: "Kantar"
        case .kargo: "Kargo"
        case .kochava: "Kochava"
        case .kopiKenangan: "KopiKenangan"
        case .kyte: "Kyte"
        case .ladiPage: "LadiPage"
        case .lazada: "Lazada"
        case .leadBolt: "LeadBolt"
        case .leadCenterCsv: "LeadCenterCSV"
        case .lifesight: "Lifesight"
        case .liveRamp: "LiveRamp"
        case .mParticle: "MParticle"
        case .macromil: "Macromil"
        case .magento: "Magento"
        case .manyChat: "ManyChat"
        case .marketo: "Marketo"
        case .mercadoShops: "MercadoShops"
        case .merkle: "Merkle"
        case .metaRouter: "MetaRouter"
        case .metaps: "Metaps"
        case .nielsen: "Nielsen"
        case .nuvemshop: "Nuvemshop"
        case .ohoChat: "OhoChat"
        case .oneChatAi: "OneChatAi"
        case .openCart: "OpenCart"
        case .other: "Other"
        case .pmg: "PMG"
        case .pancake: "Pancake"
        case .placedPoweredByFoursquare: "Placed_powered_by_Foursquare"
        case .prestaShop: "PrestaShop"
        case .qiscus: "Qiscus"
        case .qontak: "Qontak"
        case .respondIo: "RespondIo"
        case .rudderStack: "RudderStack"
        case .shopline: "SHOPLINE"
        case .salesforce: "Salesforce"
        case .salesforceMarketingCloud: "SalesforceMarketingCloud"
        case .sapo: "Sapo"
        case .segment: "Segment"
        case .servingsSys: "ServingsSys"
        case .shift4Shop: "Shift4Shop"
        case .shopify: "Shopify"
        case .shoplazza: "Shoplazza"
        case .shopware: "Shopware"
        case .signalSight: "SignalSight"
        case .singoo: "Singoo"
        case .singooCloud: "SingooCloud"
        case .singular: "Singular"
        case .square: "Square"
        case .tealium: "Tealium"
        case .tenjin: "Tenjin"
        case .testee: "Testee"
        case .ticketmaster: "Ticketmaster"
        case .tiendanube: "Tiendanube"
        case .tikTokAppApi: "TikTokAppAPI"
        case .tikTokBusinessSdk: "TikTokBusinessSDK"
        case .tikTokCustomInstantPage: "TikTokCustomInstantPage"
        case .tikTokEc1PSeller: "TikTokEC1PSeller"
        case .tikTokEc3PStore: "TikTokEC3PStore"
        case .tikTokLeadAd: "TikTokLeadAd"
        case .tlnkIo: "TlnkIo"
        case .tomoroCoffee: "TomoroCoffee"
        case .tray: "Tray"
        case .tripleWhale: "TripleWhale"
        case .vtex: "VTEX"
        case .vidoadsplus: "Vidoadsplus"
        case .weborama: "Weborama"
        case .wix: "Wix"
        case .wooCommerce: "WooCommerce"
        case .wordPress: "WordPress"
        case .zzg: "ZZG"
        case .zapier: "Zapier"
        case .zoho: "Zoho"
        case .zwiz: "Zwiz"
        case .doubleverify: "doubleverify"
        case .lojaintegrada: "lojaintegrada"
        case .myTracker: "myTracker"
        case .otherValue(let value): value
        }
    }
}

extension TikTokBusinessContracts2.App.Request.Update.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "IOS": .ios
            case "PC": .pc
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .ios: "IOS"
        case .pc: "PC"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.App.Request.Update {
    public enum EnableRetargeting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retargeting
        case nonRetargeting
        case other(String)
    }
}

extension TikTokBusinessContracts2.App.Request.Update {
    public enum Partner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adBrix
        case adform
        case adjust
        case adobe
        case adobeRtcdp
        case adzcore
        case amperity
        case anyTrack
        case appAdforce
        case appLink
        case appMetrica
        case appsFlyer
        case apptrian
        case ayomakan
        case base
        case bigCommerce
        case bird
        case blip
        case blotout
        case ctmDefault
        case cafe24
        case capico
        case chatcone
        case cheq
        case cinarra
        case commandersAct
        case conversionLiftStudy
        case dataHash
        case dentsu
        case desty
        case doubleClick
        case driftrock
        case ecwid
        case ecwidReseller
        case elevar
        case eventbrite
        case eventsApiGateway
        case fandango
        case flashTalking
        case futureShop
        case gamesight
        case googleSheet
        case googleTagManagerClient
        case googleTagManagerServer
        case grivy
        case habu
        case halosis
        case haravan
        case hiPlatform
        case hightouch
        case huangbaoche
        case hubSpot
        case journify
        case kantar
        case kargo
        case kochava
        case kopiKenangan
        case kyte
        case ladiPage
        case lazada
        case leadBolt
        case leadCenterCsv
        case lifesight
        case liveRamp
        case mParticle
        case macromil
        case magento
        case manyChat
        case marketo
        case mercadoShops
        case merkle
        case metaRouter
        case metaps
        case nielsen
        case nuvemshop
        case ohoChat
        case oneChatAi
        case openCart
        case other
        case pmg
        case pancake
        case placedPoweredByFoursquare
        case prestaShop
        case qiscus
        case qontak
        case respondIo
        case rudderStack
        case shopline
        case salesforce
        case salesforceMarketingCloud
        case sapo
        case segment
        case servingsSys
        case shift4Shop
        case shopify
        case shoplazza
        case shopware
        case signalSight
        case singoo
        case singooCloud
        case singular
        case square
        case tealium
        case tenjin
        case testee
        case ticketmaster
        case tiendanube
        case tikTokAppApi
        case tikTokBusinessSdk
        case tikTokCustomInstantPage
        case tikTokEc1PSeller
        case tikTokEc3PStore
        case tikTokLeadAd
        case tlnkIo
        case tomoroCoffee
        case tray
        case tripleWhale
        case vtex
        case vidoadsplus
        case weborama
        case wix
        case wooCommerce
        case wordPress
        case zzg
        case zapier
        case zoho
        case zwiz
        case doubleverify
        case lojaintegrada
        case myTracker
        case otherValue(String)
    }
}

extension TikTokBusinessContracts2.App.Request.Update {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case pc
        case unknown
        case other(String)
    }
}

extension TikTokBusinessContracts2.App.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingUrl: Hashable, Sendable, JSON.Coded {
        public var clickUrl: String?
        public var impressionUrl: String?
        public var retargetingClickUrl: String?
        public var retargetingImpressionUrl: String?

        public init(clickUrl: String? = nil, impressionUrl: String? = nil, retargetingClickUrl: String? = nil, retargetingImpressionUrl: String? = nil) {
            self.clickUrl = clickUrl
            self.impressionUrl = impressionUrl
            self.retargetingClickUrl = retargetingClickUrl
            self.retargetingImpressionUrl = retargetingImpressionUrl
        }
    }
}
