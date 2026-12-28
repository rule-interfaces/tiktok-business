public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Creative: Creative.Interface, Sendable {
        public protocol Interface {
            var asset: TikTokBusinessContracts2.Creative.Asset { get }
            var image: TikTokBusinessContracts2.Creative.Image { get }
            var portfolio: TikTokBusinessContracts2.Creative.Portfolio { get }
            var shareableLink: TikTokBusinessContracts2.Creative.ShareableLink { get }
            var smartText: TikTokBusinessContracts2.Creative.SmartText { get }
        }
    }
}

extension TikTokBusinessContracts2.Creative: HTTP.Interface {}
