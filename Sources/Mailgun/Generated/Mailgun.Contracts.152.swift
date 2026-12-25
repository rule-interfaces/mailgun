public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V5.Accounts.Limit {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Custom: Custom.Interface, Sendable {
        public protocol Interface {
            var monthly: Mailgun.API.V5.Accounts.Limit.Custom.Monthly { get }
            var enable: Mailgun.API.V5.Accounts.Limit.Custom.Enable { get }
        }
    }
}

extension Mailgun.API.V5.Accounts.Limit.Custom: HTTP.Interface {}
