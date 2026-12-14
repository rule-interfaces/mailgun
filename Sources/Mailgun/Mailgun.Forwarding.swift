public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Mailgun {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Forwarding: Forwarding.Interface, Sendable {
        public protocol Interface {
            func forward(_ message: Mailgun.Forwarded) async throws(Mailgun.Failure)
        }
    }
}

extension Mailgun.Forwarding: HTTP.Interface {}

extension Mailgun.Forwarding.Forward.Input: JSON.Coded {}
