public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Thresholds: Thresholds.Interface, Sendable {
        public protocol Interface {
            var alerts: MailgunContracts2.V1.Thresholds.Alerts { get }
            var limits: MailgunContracts2.V1.Thresholds.Limits { get }
            var hits: MailgunContracts2.V1.Thresholds.Hits { get }
        }
    }
}

extension MailgunContracts2.V1.Thresholds: HTTP.Interface {}
