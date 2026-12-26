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

extension MailgunContracts1.V3.Address.Private {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parse: Parse.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MailgunContracts1.V3.Address.Private.Parse.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3ParseResponse
            func create(_ query: MailgunContracts1.V3.Address.Private.Parse.Request.CreateQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3ParseResponse
        }
    }
}

extension MailgunContracts1.V3.Address.Private.Parse: HTTP.Interface {}

extension MailgunContracts1.V3.Address.Private.Parse.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/address/private/parse"
        HTTP.Query.form(MailgunContracts1.V3.Address.Private.Parse.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Address.Private.Parse.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/address/private/parse"
        HTTP.Query.form(MailgunContracts1.V3.Address.Private.Parse.Request.CreateQuery.self)
    }
}

extension MailgunContracts1.V3.Address.Private.Parse {
    public enum Request {}
}

extension MailgunContracts1.V3.Address.Private.Parse.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var addresses: String
        public var syntaxOnly: Bool?

        public init(addresses: String, syntaxOnly: Bool? = nil) {
            self.addresses = addresses
            self.syntaxOnly = syntaxOnly
        }
    }
}

extension MailgunContracts1.V3.Address.Private.Parse.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var addresses: String
        public var syntaxOnly: Bool?

        public init(addresses: String, syntaxOnly: Bool? = nil) {
            self.addresses = addresses
            self.syntaxOnly = syntaxOnly
        }
    }
}
