public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandbox: Sandbox.Interface, Sendable {
        public protocol Interface {
            var authRecipients: MailgunContracts2.V5.Sandbox.AuthRecipients { get }
        }
    }
}

extension MailgunContracts2.V5.Sandbox: HTTP.Interface {}
