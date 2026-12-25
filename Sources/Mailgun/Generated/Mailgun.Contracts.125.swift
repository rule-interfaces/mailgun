public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1.Alerts.Settings {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var signingKey: Mailgun.API.V1.Alerts.Settings.Webhooks.SigningKey { get }
        }
    }
}

extension Mailgun.API.V1.Alerts.Settings.Webhooks: HTTP.Interface {}
