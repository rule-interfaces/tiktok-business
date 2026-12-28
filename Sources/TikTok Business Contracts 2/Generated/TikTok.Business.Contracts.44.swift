public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GmvMax: GmvMax.Interface, Sendable {
        public protocol Interface {
            var bid: TikTokBusinessContracts2.GmvMax.Bid { get }
            var customAnchorVideoList: TikTokBusinessContracts2.GmvMax.CustomAnchorVideoList { get }
            var exclusiveAuthorization: TikTokBusinessContracts2.GmvMax.ExclusiveAuthorization { get }
            var identity: TikTokBusinessContracts2.GmvMax.Identity { get }
            var occupiedCustomShopAds: TikTokBusinessContracts2.GmvMax.OccupiedCustomShopAds { get }
            var report: TikTokBusinessContracts2.GmvMax.Report { get }
            var store: TikTokBusinessContracts2.GmvMax.Store { get }
            var video: TikTokBusinessContracts2.GmvMax.Video { get }
        }
    }
}

extension TikTokBusinessContracts2.GmvMax: HTTP.Interface {}
