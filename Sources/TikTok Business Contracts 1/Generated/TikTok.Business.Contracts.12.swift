public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts1.Bc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            var transaction: TikTokBusinessContracts1.Bc.Account.Transaction { get }
        }
    }
}

extension TikTokBusinessContracts1.Bc.Account: HTTP.Interface {}
