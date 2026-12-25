public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V5.Accounts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limit: Limit.Interface, Sendable {
        public protocol Interface {
            var custom: Mailgun.API.V5.Accounts.Limit.Custom { get }
        }
    }
}

extension Mailgun.API.V5.Accounts.Limit: HTTP.Interface {}
