public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audience: Audience.Interface, Sendable {
        public protocol Interface {
            var insight: TikTokBusinessContracts2.Audience.Insight { get }
        }
    }
}

extension TikTokBusinessContracts2.Audience: HTTP.Interface {}
