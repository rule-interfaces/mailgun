public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1.Alerts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var test: Mailgun.API.V1.Alerts.Webhooks.Test { get }
        }
    }
}

extension Mailgun.API.V1.Alerts.Webhooks: HTTP.Interface {}
