public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Mailgun {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Validations: Validations.Interface, Sendable {
        public protocol Interface {
            func validate(_ address: Email.Address) async throws(Mailgun.Failure) -> Mailgun.Validation
        }
    }
}

extension Mailgun.Validations: HTTP.Interface {}

extension Mailgun.Validations.Validate.Input: JSON.Coded {}
