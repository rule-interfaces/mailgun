public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            var events: Mailgun.API.V1.Alerts.Events { get }
            var settings: Mailgun.API.V1.Alerts.Settings { get }
            var webhooks: Mailgun.API.V1.Alerts.Webhooks { get }
            var email: Mailgun.API.V1.Alerts.Email { get }
            var slack: Mailgun.API.V1.Alerts.Slack { get }
        }
    }
}

extension Mailgun.API.V1.Alerts: HTTP.Interface {}
