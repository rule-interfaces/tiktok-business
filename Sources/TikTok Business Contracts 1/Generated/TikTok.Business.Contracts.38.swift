public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct File: File.Interface, Sendable {
        public protocol Interface {
            var image: TikTokBusinessContracts1.File.Image { get }
            var video: TikTokBusinessContracts1.File.Video { get }
        }
    }
}

extension TikTokBusinessContracts1.File: HTTP.Interface {}
