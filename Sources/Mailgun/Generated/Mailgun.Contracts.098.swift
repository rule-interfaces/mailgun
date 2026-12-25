public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dkim: Dkim.Interface, Sendable {
        public protocol Interface {
            var keys: Mailgun.API.V1.Dkim.Keys { get }
        }
    }
}

extension Mailgun.API.V1.Dkim: HTTP.Interface {}
