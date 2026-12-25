public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1.Alerts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var test: Mailgun.API.V1.Alerts.Email.Test { get }
        }
    }
}

extension Mailgun.API.V1.Alerts.Email: HTTP.Interface {}
