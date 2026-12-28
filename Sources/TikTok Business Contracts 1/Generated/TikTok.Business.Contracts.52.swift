public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts1.Tool {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrandSafety: BrandSafety.Interface, Sendable {
        public protocol Interface {
            var partner: TikTokBusinessContracts1.Tool.BrandSafety.Partner { get }
        }
    }
}

extension TikTokBusinessContracts1.Tool.BrandSafety: HTTP.Interface {}
