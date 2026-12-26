public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V5.Accounts.Limit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Custom: Custom.Interface, Sendable {
        public protocol Interface {
            var monthly: MailgunContracts2.V5.Accounts.Limit.Custom.Monthly { get }
            var enable: MailgunContracts2.V5.Accounts.Limit.Custom.Enable { get }
        }
    }
}

extension MailgunContracts2.V5.Accounts.Limit.Custom: HTTP.Interface {}
