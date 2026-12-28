public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SmartPlus: SmartPlus.Interface, Sendable {
        public protocol Interface {
            var ad: TikTokBusinessContracts3.SmartPlus.Ad { get }
            var adgroup: TikTokBusinessContracts3.SmartPlus.Adgroup { get }
            var campaign: TikTokBusinessContracts3.SmartPlus.Campaign { get }
            var materialReport: TikTokBusinessContracts3.SmartPlus.MaterialReport { get }
            var material: TikTokBusinessContracts3.SmartPlus.Material { get }
        }
    }
}

extension TikTokBusinessContracts3.SmartPlus: HTTP.Interface {}
