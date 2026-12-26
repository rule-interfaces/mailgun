public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Thresholds: Thresholds.Interface, Sendable {
        public protocol Interface {
            var limits: MailgunContracts2.V2.Thresholds.Limits { get }
            var limitsPrimary: MailgunContracts2.V2.Thresholds.LimitsPrimary { get }
        }
    }
}

extension MailgunContracts2.V2.Thresholds: HTTP.Interface {}
