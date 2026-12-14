public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Mailgun {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Unsubscribes: Unsubscribes.Interface, Sendable {
        public protocol Interface {
            func list(domain: Domain, _ page: Mailgun.Suppressions.Page) async throws(Mailgun.Failure) -> Mailgun.Page<Mailgun.Unsubscribe>
            func retrieve(domain: Domain, address: Email.Address) async throws(Mailgun.Failure) -> Mailgun.Unsubscribe
            func add(domain: Domain, _ unsubscribes: [Mailgun.Unsubscribe]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(domain: Domain, address: Email.Address) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func clear(domain: Domain) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.Unsubscribes: HTTP.Interface {}

extension Mailgun.Unsubscribes.List.Input: JSON.Coded {}

extension Mailgun.Unsubscribes.Retrieve.Input: JSON.Coded {}

extension Mailgun.Unsubscribes.Add.Input: JSON.Coded {}

extension Mailgun.Unsubscribes.Delete.Input: JSON.Coded {}

extension Mailgun.Unsubscribes.Clear.Input: JSON.Coded {}
