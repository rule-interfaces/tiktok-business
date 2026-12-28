public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts1.Bc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoice: Invoice.Interface, Sendable {
        public protocol Interface {
            var unpaid: TikTokBusinessContracts1.Bc.Invoice.Unpaid { get }
        }
    }
}

extension TikTokBusinessContracts1.Bc.Invoice: HTTP.Interface {}
