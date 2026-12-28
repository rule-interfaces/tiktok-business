public import HTTP
public import HTTP_Router_Interface
public import Interface
public import TikTok_Business_Contracts_1
public import TikTok_Business_Contracts_2
public import TikTok_Business_Contracts_3

extension TikTokBusinessContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var ad: TikTokBusinessContracts1.Ad { get }
            var adgroup: TikTokBusinessContracts1.Adgroup { get }
            var advertiser: TikTokBusinessContracts1.Advertiser { get }
            var bc: TikTokBusinessContracts1.Bc { get }
            var campaign: TikTokBusinessContracts1.Campaign { get }
            var file: TikTokBusinessContracts1.File { get }
            var identity: TikTokBusinessContracts1.Identity { get }
            var oauth2: TikTokBusinessContracts1.Oauth2 { get }
            var pixel: TikTokBusinessContracts1.Pixel { get }
            var tool: TikTokBusinessContracts1.Tool { get }
            var app: TikTokBusinessContracts2.App { get }
            var audience: TikTokBusinessContracts2.Audience { get }
            var blockedword: TikTokBusinessContracts2.Blockedword { get }
            var catalog: TikTokBusinessContracts2.Catalog { get }
            var comment: TikTokBusinessContracts2.Comment { get }
            var creative: TikTokBusinessContracts2.Creative { get }
            var discovery: TikTokBusinessContracts2.Discovery { get }
            var dmp: TikTokBusinessContracts2.Dmp { get }
            var gmvMax: TikTokBusinessContracts2.GmvMax { get }
            var offline: TikTokBusinessContracts2.Offline { get }
            var optimizer: TikTokBusinessContracts2.Optimizer { get }
            var pangleAudiencePackage: TikTokBusinessContracts2.PangleAudiencePackage { get }
            var pangleBlockList: TikTokBusinessContracts2.PangleBlockList { get }
            var playable: TikTokBusinessContracts3.Playable { get }
            var report: TikTokBusinessContracts3.Report { get }
            var search: TikTokBusinessContracts3.Search { get }
            var smartPlus: TikTokBusinessContracts3.SmartPlus { get }
            var term: TikTokBusinessContracts3.Term { get }
        }
    }
}

extension TikTokBusinessContracts.API: HTTP.Interface {}

extension TikTokBusinessContracts.API {
    public typealias Ad = TikTokBusinessContracts1.Ad
}

extension TikTokBusinessContracts.API {
    public typealias Adgroup = TikTokBusinessContracts1.Adgroup
}

extension TikTokBusinessContracts.API {
    public typealias Advertiser = TikTokBusinessContracts1.Advertiser
}

extension TikTokBusinessContracts.API {
    public typealias Bc = TikTokBusinessContracts1.Bc
}

extension TikTokBusinessContracts.API {
    public typealias Campaign = TikTokBusinessContracts1.Campaign
}

extension TikTokBusinessContracts.API {
    public typealias File = TikTokBusinessContracts1.File
}

extension TikTokBusinessContracts.API {
    public typealias Identity = TikTokBusinessContracts1.Identity
}

extension TikTokBusinessContracts.API {
    public typealias Oauth2 = TikTokBusinessContracts1.Oauth2
}

extension TikTokBusinessContracts.API {
    public typealias Pixel = TikTokBusinessContracts1.Pixel
}

extension TikTokBusinessContracts.API {
    public typealias Tool = TikTokBusinessContracts1.Tool
}

extension TikTokBusinessContracts.API {
    public typealias App = TikTokBusinessContracts2.App
}

extension TikTokBusinessContracts.API {
    public typealias Audience = TikTokBusinessContracts2.Audience
}

extension TikTokBusinessContracts.API {
    public typealias Blockedword = TikTokBusinessContracts2.Blockedword
}

extension TikTokBusinessContracts.API {
    public typealias Catalog = TikTokBusinessContracts2.Catalog
}

extension TikTokBusinessContracts.API {
    public typealias Comment = TikTokBusinessContracts2.Comment
}

extension TikTokBusinessContracts.API {
    public typealias Creative = TikTokBusinessContracts2.Creative
}

extension TikTokBusinessContracts.API {
    public typealias Discovery = TikTokBusinessContracts2.Discovery
}

extension TikTokBusinessContracts.API {
    public typealias Dmp = TikTokBusinessContracts2.Dmp
}

extension TikTokBusinessContracts.API {
    public typealias GmvMax = TikTokBusinessContracts2.GmvMax
}

extension TikTokBusinessContracts.API {
    public typealias Offline = TikTokBusinessContracts2.Offline
}

extension TikTokBusinessContracts.API {
    public typealias Optimizer = TikTokBusinessContracts2.Optimizer
}

extension TikTokBusinessContracts.API {
    public typealias PangleAudiencePackage = TikTokBusinessContracts2.PangleAudiencePackage
}

extension TikTokBusinessContracts.API {
    public typealias PangleBlockList = TikTokBusinessContracts2.PangleBlockList
}

extension TikTokBusinessContracts.API {
    public typealias Playable = TikTokBusinessContracts3.Playable
}

extension TikTokBusinessContracts.API {
    public typealias Report = TikTokBusinessContracts3.Report
}

extension TikTokBusinessContracts.API {
    public typealias Search = TikTokBusinessContracts3.Search
}

extension TikTokBusinessContracts.API {
    public typealias SmartPlus = TikTokBusinessContracts3.SmartPlus
}

extension TikTokBusinessContracts.API {
    public typealias Term = TikTokBusinessContracts3.Term
}
