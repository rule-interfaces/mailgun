public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V5 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandbox: Sandbox.Interface, Sendable {
        public protocol Interface {
            var authRecipients: Mailgun.API.V5.Sandbox.AuthRecipients { get }
        }
    }
}

extension Mailgun.API.V5.Sandbox: HTTP.Interface {}
