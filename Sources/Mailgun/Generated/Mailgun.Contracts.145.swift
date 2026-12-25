public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mailgun.API.V5.Accounts.Subaccounts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            func replace(
                subaccountId: String,
                _ request: Mailgun.API.V5.Accounts.Subaccounts.Features.Request.Replace
            ) async throws(Mailgun.Failure) -> Mailgun.API.V5.Accounts.Subaccounts.Features.Reply.Replace
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Features: HTTP.Interface {}

extension Mailgun.API.V5.Accounts.Subaccounts.Features.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v5/accounts/subaccounts"
        \.subaccountId
        "features"
        HTTP.Body.form(Mailgun.API.V5.Accounts.Subaccounts.Features.Request.Replace.self)
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Features {
    public enum Request {}
}

extension Mailgun.API.V5.Accounts.Subaccounts.Features.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Replace: Hashable, Sendable, Form.Coded {
        public var emailPreview: String?
        public var inboxPlacement: String?
        public var sending: String?
        public var validations: String?
        public var validationsBulk: String?

        public init(emailPreview: String? = nil, inboxPlacement: String? = nil, sending: String? = nil, validations: String? = nil, validationsBulk: String? = nil) {
            self.emailPreview = emailPreview
            self.inboxPlacement = inboxPlacement
            self.sending = sending
            self.validations = validations
            self.validationsBulk = validationsBulk
        }
    }
}

extension Mailgun.API.V5.Accounts.Subaccounts.Features {
    public enum Reply {}
}

extension Mailgun.API.V5.Accounts.Subaccounts.Features.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var features: JSON?

        public init(features: JSON? = nil) {
            self.features = features
        }
    }
}
