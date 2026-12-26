public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var test: MailgunContracts2.V1.Alerts.Email.Test { get }
        }
    }
}

extension MailgunContracts2.V1.Alerts.Email: HTTP.Interface {}
