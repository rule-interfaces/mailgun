public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.Suppressions {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var unsubscribes: Mailgun.Unsubscribes { get }
            var bounces: Mailgun.Bounces { get }
            var complaints: Mailgun.Complaints { get }
        }
    }
}

extension Mailgun.Suppressions.API: HTTP.Interface {}
