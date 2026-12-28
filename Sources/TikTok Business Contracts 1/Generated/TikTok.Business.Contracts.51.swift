public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts1.Tool.BrandSafety {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Partner: Partner.Interface, Sendable {
        public protocol Interface {
            var authorize: TikTokBusinessContracts1.Tool.BrandSafety.Partner.Authorize { get }
        }
    }
}

extension TikTokBusinessContracts1.Tool.BrandSafety.Partner: HTTP.Interface {}
