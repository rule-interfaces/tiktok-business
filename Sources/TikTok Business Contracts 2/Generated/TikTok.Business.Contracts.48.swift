public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Optimizer: Optimizer.Interface, Sendable {
        public protocol Interface {
            var rule: TikTokBusinessContracts2.Optimizer.Rule { get }
        }
    }
}

extension TikTokBusinessContracts2.Optimizer: HTTP.Interface {}
