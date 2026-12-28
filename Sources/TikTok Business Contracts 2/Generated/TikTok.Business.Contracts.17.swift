public import Form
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
    public struct Catalog: Catalog.Interface, Sendable {
        public protocol Interface {
            var availableCountry: TikTokBusinessContracts2.Catalog.AvailableCountry { get }
            var eventsource: TikTokBusinessContracts2.Catalog.Eventsource { get }
            var eventsourceBind: TikTokBusinessContracts2.Catalog.EventsourceBind { get }
            var feed: TikTokBusinessContracts2.Catalog.Feed { get }
            var lexicon: TikTokBusinessContracts2.Catalog.Lexicon { get }
            var locationCurrency: TikTokBusinessContracts2.Catalog.LocationCurrency { get }
            var productValue: TikTokBusinessContracts2.Catalog.ProductValue { get }
            var set: TikTokBusinessContracts2.Catalog.Set { get }
            var video: TikTokBusinessContracts2.Catalog.Video { get }
            func capitalize(_ request: TikTokBusinessContracts2.Catalog.Request.Capitalize) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Capitalize
            func create(_ request: TikTokBusinessContracts2.Catalog.Request.Create) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Create
            func delete(_ request: TikTokBusinessContracts2.Catalog.Request.Delete) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Delete
            func get(_ query: TikTokBusinessContracts2.Catalog.Request.GetQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Get
            func overview(_ query: TikTokBusinessContracts2.Catalog.Request.OverviewQuery) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Overview
            func update(_ request: TikTokBusinessContracts2.Catalog.Request.Update) async throws(TikTok.Business.Failure) -> TikTokBusinessContracts2.Catalog.Reply.Update
        }
    }
}

extension TikTokBusinessContracts2.Catalog: HTTP.Interface {}

extension TikTokBusinessContracts2.Catalog.Capitalize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/capitalize"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Request.Capitalize.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Reply.Capitalize.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Reply.Capitalize.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/create"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Reply.Create.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Reply.Create.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/delete"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Reply.Delete.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Reply.Delete.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/catalog/get"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Catalog.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Reply.Get.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Reply.Get.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Overview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "open_api/v1.3/catalog/overview"
        HTTP.Segment("")
        HTTP.Query.form(TikTokBusinessContracts2.Catalog.Request.OverviewQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Reply.Overview.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Reply.Overview.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "open_api/v1.3/catalog/update"
        HTTP.Segment("")
        HTTP.Body.json(TikTokBusinessContracts2.Catalog.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<TikTokBusinessContracts2.Catalog.Reply.Update.Codec>, TikTok.Business.Failure.Refusal> {
        .init(HTTP.Reply.JSON(TikTokBusinessContracts2.Catalog.Reply.Update.coder), or: TikTok.Business.Failure.Refusal(withinSuccess: true))
    }
}

extension TikTokBusinessContracts2.Catalog {
    public enum Request {}
}

extension TikTokBusinessContracts2.Catalog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capitalize: Hashable, Sendable, JSON.Coded {
        public var advertiserId: String
        public var bcId: String
        public var catalogId: String

        public init(advertiserId: String, bcId: String, catalogId: String) {
            self.advertiserId = advertiserId
            self.bcId = bcId
            self.catalogId = catalogId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogConf: TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf
        public var catalogType: TikTokBusinessContracts2.Catalog.Request.Create.CatalogType
        public var name: String
        public var creativeAssetType: String?

        public init(
            bcId: String,
            catalogConf: TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf,
            catalogType: TikTokBusinessContracts2.Catalog.Request.Create.CatalogType,
            name: String,
            creativeAssetType: String? = nil
        ) {
            self.bcId = bcId
            self.catalogConf = catalogConf
            self.catalogType = catalogType
            self.name = name
            self.creativeAssetType = creativeAssetType
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String

        public init(bcId: String, catalogId: String) {
            self.bcId = bcId
            self.catalogId = catalogId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bcId: String
        public var catalogId: String?
        public var page: Int64?
        public var pageSize: Int64?

        public init(bcId: String, catalogId: String? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OverviewQuery: Hashable, Sendable, Form.Coded {
        public var catalogId: String
        public var bcId: String

        public init(catalogId: String, bcId: String) {
            self.catalogId = catalogId
            self.bcId = bcId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bcId: String
        public var catalogId: String
        public var name: String

        public init(bcId: String, catalogId: String, name: String) {
            self.bcId = bcId
            self.catalogId = catalogId
            self.name = name
        }
    }
}

extension TikTokBusinessContracts2.Catalog {
    public enum Reply {}
}

extension TikTokBusinessContracts2.Catalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capitalize: Hashable, Sendable, JSON.Coded {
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

extension TikTokBusinessContracts2.Catalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Reply.Create.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Reply.Create.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Reply.Delete.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Reply.Delete.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Reply.Get.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Reply.Get.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overview: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Reply.Overview.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Reply.Overview.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: TikTokBusinessContracts2.Catalog.Reply.Update.Data?
        public var message: String?
        public var requestId: String?

        public init(code: Int64? = nil, data: TikTokBusinessContracts2.Catalog.Reply.Update.Data? = nil, message: String? = nil, requestId: String? = nil) {
            self.code = code
            self.data = data
            self.message = message
            self.requestId = requestId
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLIENT": .client
            case "BUSINESS_PLATFORM": .businessPlatform
            case "PARTNER": .partner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "CLIENT"
        case .businessPlatform: "BUSINESS_PLATFORM"
        case .partner: "PARTNER"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AED": .aed
            case "ALL": .all
            case "AOA": .aoa
            case "ARS": .ars
            case "AUD": .aud
            case "BAM": .bam
            case "BDT": .bdt
            case "BGN": .bgn
            case "BHD": .bhd
            case "BND": .bnd
            case "BOB": .bob
            case "BRL": .brl
            case "BWP": .bwp
            case "BYN": .byn
            case "CAD": .cad
            case "CHF": .chf
            case "CLP": .clp
            case "CNY": .cny
            case "COP": .cop
            case "CRC": .crc
            case "CZK": .czk
            case "DKK": .dkk
            case "DZD": .dzd
            case "EGP": .egp
            case "EUR": .eur
            case "GBP": .gbp
            case "GHS": .ghs
            case "GTQ": .gtq
            case "GYD": .gyd
            case "HKD": .hkd
            case "HNL": .hnl
            case "HRK": .hrk
            case "HUF": .huf
            case "IDR": .idr
            case "ILS": .ils
            case "INR": .inr
            case "IQD": .iqd
            case "IRR": .irr
            case "ISK": .isk
            case "JOD": .jod
            case "JPY": .jpy
            case "KES": .kes
            case "KHR": .khr
            case "KRW": .krw
            case "KWD": .kwd
            case "KZT": .kzt
            case "LAK": .lak
            case "LBP": .lbp
            case "LKR": .lkr
            case "LYD": .lyd
            case "MAD": .mad
            case "MDL": .mdl
            case "MKD": .mkd
            case "MMK": .mmk
            case "MNT": .mnt
            case "MOP": .mop
            case "MUR": .mur
            case "MVR": .mvr
            case "MWK": .mwk
            case "MXN": .mxn
            case "MYR": .myr
            case "NGN": .ngn
            case "NIO": .nio
            case "NOK": .nok
            case "NPR": .npr
            case "NZD": .nzd
            case "OMNI": .omni
            case "OMR": .omr
            case "PEN": .pen
            case "PHP": .php
            case "PKR": .pkr
            case "PLN": .pln
            case "PYG": .pyg
            case "QAR": .qar
            case "RON": .ron
            case "RSD": .rsd
            case "RUB": .rub
            case "SAR": .sar
            case "SDG": .sdg
            case "SEK": .sek
            case "SGD": .sgd
            case "SLL": .sll
            case "SRD": .srd
            case "SSP": .ssp
            case "SYP": .syp
            case "THB": .thb
            case "TND": .tnd
            case "TRY": .`try`
            case "TWD": .twd
            case "TZS": .tzs
            case "UAH": .uah
            case "UGX": .ugx
            case "USD": .usd
            case "UYU": .uyu
            case "UZS": .uzs
            case "VEF": .vef
            case "VND": .vnd
            case "XAF": .xaf
            case "YER": .yer
            case "ZAR": .zar
            case "ZMW": .zmw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aed: "AED"
        case .all: "ALL"
        case .aoa: "AOA"
        case .ars: "ARS"
        case .aud: "AUD"
        case .bam: "BAM"
        case .bdt: "BDT"
        case .bgn: "BGN"
        case .bhd: "BHD"
        case .bnd: "BND"
        case .bob: "BOB"
        case .brl: "BRL"
        case .bwp: "BWP"
        case .byn: "BYN"
        case .cad: "CAD"
        case .chf: "CHF"
        case .clp: "CLP"
        case .cny: "CNY"
        case .cop: "COP"
        case .crc: "CRC"
        case .czk: "CZK"
        case .dkk: "DKK"
        case .dzd: "DZD"
        case .egp: "EGP"
        case .eur: "EUR"
        case .gbp: "GBP"
        case .ghs: "GHS"
        case .gtq: "GTQ"
        case .gyd: "GYD"
        case .hkd: "HKD"
        case .hnl: "HNL"
        case .hrk: "HRK"
        case .huf: "HUF"
        case .idr: "IDR"
        case .ils: "ILS"
        case .inr: "INR"
        case .iqd: "IQD"
        case .irr: "IRR"
        case .isk: "ISK"
        case .jod: "JOD"
        case .jpy: "JPY"
        case .kes: "KES"
        case .khr: "KHR"
        case .krw: "KRW"
        case .kwd: "KWD"
        case .kzt: "KZT"
        case .lak: "LAK"
        case .lbp: "LBP"
        case .lkr: "LKR"
        case .lyd: "LYD"
        case .mad: "MAD"
        case .mdl: "MDL"
        case .mkd: "MKD"
        case .mmk: "MMK"
        case .mnt: "MNT"
        case .mop: "MOP"
        case .mur: "MUR"
        case .mvr: "MVR"
        case .mwk: "MWK"
        case .mxn: "MXN"
        case .myr: "MYR"
        case .ngn: "NGN"
        case .nio: "NIO"
        case .nok: "NOK"
        case .npr: "NPR"
        case .nzd: "NZD"
        case .omni: "OMNI"
        case .omr: "OMR"
        case .pen: "PEN"
        case .php: "PHP"
        case .pkr: "PKR"
        case .pln: "PLN"
        case .pyg: "PYG"
        case .qar: "QAR"
        case .ron: "RON"
        case .rsd: "RSD"
        case .rub: "RUB"
        case .sar: "SAR"
        case .sdg: "SDG"
        case .sek: "SEK"
        case .sgd: "SGD"
        case .sll: "SLL"
        case .srd: "SRD"
        case .ssp: "SSP"
        case .syp: "SYP"
        case .thb: "THB"
        case .tnd: "TND"
        case .`try`: "TRY"
        case .twd: "TWD"
        case .tzs: "TZS"
        case .uah: "UAH"
        case .ugx: "UGX"
        case .usd: "USD"
        case .uyu: "UYU"
        case .uzs: "UZS"
        case .vef: "VEF"
        case .vnd: "VND"
        case .xaf: "XAF"
        case .yer: "YER"
        case .zar: "ZAR"
        case .zmw: "ZMW"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case businessPlatform
        case partner
        case other(String)
    }
}

extension TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aed
        case all
        case aoa
        case ars
        case aud
        case bam
        case bdt
        case bgn
        case bhd
        case bnd
        case bob
        case brl
        case bwp
        case byn
        case cad
        case chf
        case clp
        case cny
        case cop
        case crc
        case czk
        case dkk
        case dzd
        case egp
        case eur
        case gbp
        case ghs
        case gtq
        case gyd
        case hkd
        case hnl
        case hrk
        case huf
        case idr
        case ils
        case inr
        case iqd
        case irr
        case isk
        case jod
        case jpy
        case kes
        case khr
        case krw
        case kwd
        case kzt
        case lak
        case lbp
        case lkr
        case lyd
        case mad
        case mdl
        case mkd
        case mmk
        case mnt
        case mop
        case mur
        case mvr
        case mwk
        case mxn
        case myr
        case ngn
        case nio
        case nok
        case npr
        case nzd
        case omni
        case omr
        case pen
        case php
        case pkr
        case pln
        case pyg
        case qar
        case ron
        case rsd
        case rub
        case sar
        case sdg
        case sek
        case sgd
        case sll
        case srd
        case ssp
        case syp
        case thb
        case tnd
        case `try`
        case twd
        case tzs
        case uah
        case ugx
        case usd
        case uyu
        case uzs
        case vef
        case vnd
        case xaf
        case yer
        case zar
        case zmw
        case other(String)
    }
}

extension TikTokBusinessContracts2.Catalog.Request.Create.CatalogType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "DESTINATION": .destination
            case "ECOM": .ecom
            case "ENTERTAINMENT": .entertainment
            case "FLIGHT": .flight
            case "HOTEL": .hotel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .destination: "DESTINATION"
        case .ecom: "ECOM"
        case .entertainment: "ENTERTAINMENT"
        case .flight: "FLIGHT"
        case .hotel: "HOTEL"
        case .other(let value): value
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogConf: Hashable, Sendable, JSON.Coded {
        public var currency: TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf.Currency
        public var regionCode: String
        public var businessPlatform: String?
        public var channel: TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf.Channel?

        public init(
            currency: TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf.Currency,
            regionCode: String,
            businessPlatform: String? = nil,
            channel: TikTokBusinessContracts2.Catalog.Request.Create.CatalogConf.Channel? = nil
        ) {
            self.currency = currency
            self.regionCode = regionCode
            self.businessPlatform = businessPlatform
            self.channel = channel
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Request.Create {
    public enum CatalogType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case destination
        case ecom
        case entertainment
        case flight
        case hotel
        case other(String)
    }
}

extension TikTokBusinessContracts2.Catalog.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var catalogId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(catalogId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.catalogId = catalogId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var catalogId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(catalogId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.catalogId = catalogId
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var list: JSON?
        public var pageInfo: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(list: JSON? = nil, pageInfo: JSON? = nil, additional: [String: JSON] = [:]) {
            self.list = list
            self.pageInfo = pageInfo
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Reply.Overview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var approved: JSON?
        public var processing: JSON?
        public var rejected: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(approved: JSON? = nil, processing: JSON? = nil, rejected: JSON? = nil, additional: [String: JSON] = [:]) {
            self.approved = approved
            self.processing = processing
            self.rejected = rejected
            self.additional = additional
        }
    }
}

extension TikTokBusinessContracts2.Catalog.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var catalogId: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(catalogId: JSON? = nil, additional: [String: JSON] = [:]) {
            self.catalogId = catalogId
            self.additional = additional
        }
    }
}
