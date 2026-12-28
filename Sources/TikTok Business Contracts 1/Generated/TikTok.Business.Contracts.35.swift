public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts1.File {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Image: Image.Interface, Sendable {
        public protocol Interface {
            var ad: TikTokBusinessContracts1.File.Image.Ad { get }
        }
    }
}

extension TikTokBusinessContracts1.File.Image: HTTP.Interface {}
