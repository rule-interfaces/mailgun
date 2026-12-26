public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V5.Accounts.Subaccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limit: Limit.Interface, Sendable {
        public protocol Interface {
            var custom: MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom { get }
        }
    }
}

extension MailgunContracts2.V5.Accounts.Subaccounts.Limit: HTTP.Interface {}
