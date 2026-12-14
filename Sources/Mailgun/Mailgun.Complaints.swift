public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Mailgun {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Complaints: Complaints.Interface, Sendable {
        public protocol Interface {
            func list(domain: Domain, _ page: Mailgun.Suppressions.Page) async throws(Mailgun.Failure) -> Mailgun.Page<Mailgun.Complaint>
            func retrieve(domain: Domain, address: Email.Address) async throws(Mailgun.Failure) -> Mailgun.Complaint
            func add(domain: Domain, _ complaints: [Mailgun.Complaint]) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(domain: Domain, address: Email.Address) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func clear(domain: Domain) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.Complaints: HTTP.Interface {}

extension Mailgun.Complaints.List.Input: JSON.Coded {}

extension Mailgun.Complaints.Retrieve.Input: JSON.Coded {}

extension Mailgun.Complaints.Add.Input: JSON.Coded {}

extension Mailgun.Complaints.Delete.Input: JSON.Coded {}

extension Mailgun.Complaints.Clear.Input: JSON.Coded {}
