public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var total: MailgunContracts1.V3.Stats.Total { get }
            var filter: MailgunContracts1.V3.Stats.Filter { get }
        }
    }
}

extension MailgunContracts1.V3.Stats: HTTP.Interface {}
