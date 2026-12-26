public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1.Thresholds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            var send: MailgunContracts2.V1.Thresholds.Alerts.Send { get }
        }
    }
}

extension MailgunContracts2.V1.Thresholds.Alerts: HTTP.Interface {}
