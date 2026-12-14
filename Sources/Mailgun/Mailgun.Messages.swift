public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Mailgun {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func send(domain: Mailgun.Domain, _ message: Mailgun.Message) async throws(Mailgun.Failure) -> Mailgun.Message.Queued
        }
    }
}

extension Mailgun.Messages: HTTP.Interface {}

extension Mailgun.Messages.Send.Input: JSON.Coded {}
