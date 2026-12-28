public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts1.File {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Video: Video.Interface, Sendable {
        public protocol Interface {
            var ad: TikTokBusinessContracts1.File.Video.Ad { get }
        }
    }
}

extension TikTokBusinessContracts1.File.Video: HTTP.Interface {}
