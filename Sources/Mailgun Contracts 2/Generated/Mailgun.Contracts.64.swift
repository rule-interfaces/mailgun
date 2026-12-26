public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V5.Accounts.Subaccounts.Limit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Custom: Custom.Interface, Sendable {
        public protocol Interface {
            var monthly: MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom.Monthly { get }
        }
    }
}

extension MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom: HTTP.Interface {}
