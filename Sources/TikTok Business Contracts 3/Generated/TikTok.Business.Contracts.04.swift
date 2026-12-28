public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTokBusinessContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Report: Report.Interface, Sendable {
        public protocol Interface {
            var integrated: TikTokBusinessContracts3.Report.Integrated { get }
            var task: TikTokBusinessContracts3.Report.Task { get }
        }
    }
}

extension TikTokBusinessContracts3.Report: HTTP.Interface {}
