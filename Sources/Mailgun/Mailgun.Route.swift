public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Mailgun {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Route: Route.Interface, Sendable {
        public protocol Interface {
            func forward(_ forwarded: Mailgun.Forwarded) async throws(Mailgun.Failure)
        }
    }
}

extension Mailgun.Route: HTTP.Interface {}

extension Mailgun.Route.Forward.Input: JSON.Coded {}
