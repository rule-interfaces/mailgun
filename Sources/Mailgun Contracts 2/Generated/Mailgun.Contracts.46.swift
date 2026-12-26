public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1.Alerts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var signingKey: MailgunContracts2.V1.Alerts.Settings.Webhooks.SigningKey { get }
        }
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Webhooks: HTTP.Interface {}
