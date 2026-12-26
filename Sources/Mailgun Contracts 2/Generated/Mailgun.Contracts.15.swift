public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V4.Address {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            var bulk: MailgunContracts2.V4.Address.Validate.Bulk { get }
            var preview: MailgunContracts2.V4.Address.Validate.Preview { get }
            var jobs: MailgunContracts2.V4.Address.Validate.Jobs { get }
            func get(_ query: MailgunContracts2.V4.Address.Validate.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.Validation
        }
    }
}

extension MailgunContracts2.V4.Address.Validate: HTTP.Interface {}

extension MailgunContracts2.V4.Address.Validate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/address/validate"
        HTTP.Query.form(MailgunContracts2.V4.Address.Validate.Request.GetQuery.self)
    }
}

extension MailgunContracts2.V4.Address.Validate {
    public enum Request {}
}

extension MailgunContracts2.V4.Address.Validate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var address: String
        public var providerLookup: Bool?

        public init(address: String, providerLookup: Bool? = nil) {
            self.address = address
            self.providerLookup = providerLookup
        }
    }
}
