public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var test: MailgunContracts2.V1.Alerts.Webhooks.Test { get }
        }
    }
}

extension MailgunContracts2.V1.Alerts.Webhooks: HTTP.Interface {}
