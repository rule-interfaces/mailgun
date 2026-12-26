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
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MailgunContracts1.V3.Address.Private.Validate.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3Response
            func create(_ query: MailgunContracts1.V3.Address.Private.Validate.Request.CreateQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunValidationsValidationV3Response
        }
    }
}

extension MailgunContracts1.V3.Address.Private.Validate: HTTP.Interface {}

extension MailgunContracts1.V3.Address.Private.Validate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/address/private/validate"
        HTTP.Query.form(MailgunContracts1.V3.Address.Private.Validate.Request.GetQuery.self)
    }
}

extension MailgunContracts1.V3.Address.Private.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/address/private/validate"
        HTTP.Query.form(MailgunContracts1.V3.Address.Private.Validate.Request.CreateQuery.self)
    }
}

extension MailgunContracts1.V3.Address.Private.Validate {
    public enum Request {}
}

extension MailgunContracts1.V3.Address.Private.Validate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var address: String
        public var mailboxVerification: Bool?

        public init(address: String, mailboxVerification: Bool? = nil) {
            self.address = address
            self.mailboxVerification = mailboxVerification
        }
    }
}

extension MailgunContracts1.V3.Address.Private.Validate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var address: String
        public var mailboxVerification: Bool?

        public init(address: String, mailboxVerification: Bool? = nil) {
            self.address = address
            self.mailboxVerification = mailboxVerification
        }
    }
}
