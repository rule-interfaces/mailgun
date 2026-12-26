public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V5: V5.Interface, Sendable {
        public protocol Interface {
            var accounts: MailgunContracts2.V5.Accounts { get }
            var sandbox: MailgunContracts2.V5.Sandbox { get }
            var users: MailgunContracts2.V5.Users { get }
        }
    }
}

extension MailgunContracts2.V5: HTTP.Interface {}
