public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V5: V5.Interface, Sendable {
        public protocol Interface {
            var accounts: Mailgun.API.V5.Accounts { get }
            var sandbox: Mailgun.API.V5.Sandbox { get }
            var users: Mailgun.API.V5.Users { get }
        }
    }
}

extension Mailgun.API.V5: HTTP.Interface {}
