public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            var events: MailgunContracts2.V1.Alerts.Events { get }
            var settings: MailgunContracts2.V1.Alerts.Settings { get }
            var webhooks: MailgunContracts2.V1.Alerts.Webhooks { get }
            var email: MailgunContracts2.V1.Alerts.Email { get }
            var slack: MailgunContracts2.V1.Alerts.Slack { get }
        }
    }
}

extension MailgunContracts2.V1.Alerts: HTTP.Interface {}
