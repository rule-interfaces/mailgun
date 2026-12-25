public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V5.Accounts.Subaccounts.Limit {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Custom: Custom.Interface, Sendable {
        public protocol Interface {
            var monthly: Mailgun.API.V5.Accounts.Subaccounts.Limit.Custom.Monthly { get }
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Limit.Custom: HTTP.Interface {}
