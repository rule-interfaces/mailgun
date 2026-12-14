public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var messages: Mailgun.Messages { get }
            var unsubscribes: Mailgun.Unsubscribes { get }
            var validations: Mailgun.Validations { get }
        }
    }
}

extension Mailgun.API: HTTP.Interface {}
