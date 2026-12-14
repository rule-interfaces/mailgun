public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Mailgun {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Unsubscribes: Unsubscribes.Interface, Sendable {
        public protocol Interface {
            func add(domain: Mailgun.Domain, _ unsubscribes: [Mailgun.Unsubscribe]) async throws(Mailgun.Failure)
        }
    }
}

extension Mailgun.Unsubscribes: HTTP.Interface {}

extension Mailgun.Unsubscribes.Add.Input: JSON.Coded {}
