public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts1.Tool {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Diagnosis: Diagnosis.Interface, Sendable {
        public protocol Interface {
            var search: TikTokBusinessContracts1.Tool.Diagnosis.Search { get }
        }
    }
}

extension TikTokBusinessContracts1.Tool.Diagnosis: HTTP.Interface {}
