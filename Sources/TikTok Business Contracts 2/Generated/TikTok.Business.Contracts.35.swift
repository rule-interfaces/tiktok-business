public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dmp: Dmp.Interface, Sendable {
        public protocol Interface {
            var customAudience: TikTokBusinessContracts2.Dmp.CustomAudience { get }
            var savedAudience: TikTokBusinessContracts2.Dmp.SavedAudience { get }
        }
    }
}

extension TikTokBusinessContracts2.Dmp: HTTP.Interface {}
