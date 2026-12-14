public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Mailgun {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Bounces: Bounces.Interface, Sendable {
        public protocol Interface {
            func list(domain: Domain, _ page: Mailgun.Suppressions.Page) async throws(Mailgun.Failure) -> Mailgun.Page<Mailgun.Bounce>
            func retrieve(domain: Domain, address: Email.Address) async throws(Mailgun.Failure) -> Mailgun.Bounce
            func add(domain: Domain, _ bounces: [Mailgun.Bounce]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(domain: Domain, address: Email.Address) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func clear(domain: Domain) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.Bounces: HTTP.Interface {}

extension Mailgun.Bounces.List.Input: JSON.Coded {}

extension Mailgun.Bounces.Retrieve.Input: JSON.Coded {}

extension Mailgun.Bounces.Add.Input: JSON.Coded {}

extension Mailgun.Bounces.Delete.Input: JSON.Coded {}

extension Mailgun.Bounces.Clear.Input: JSON.Coded {}
