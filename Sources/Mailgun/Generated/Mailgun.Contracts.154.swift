public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V5 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var subaccounts: Mailgun.API.V5.Accounts.Subaccounts { get }
            var httpSigningKey: Mailgun.API.V5.Accounts.HttpSigningKey { get }
            var resendActivationEmail: Mailgun.API.V5.Accounts.ResendActivationEmail { get }
            var features: Mailgun.API.V5.Accounts.Features { get }
            var limit: Mailgun.API.V5.Accounts.Limit { get }
            func replace(_ query: Mailgun.API.V5.Accounts.Request.ReplaceQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericMessage
        }
    }
}

extension Mailgun.API.V5.Accounts: HTTP.Interface {}

extension Mailgun.API.V5.Accounts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v5/accounts"
        HTTP.Query.form(Mailgun.API.V5.Accounts.Request.ReplaceQuery.self)
    }
}

extension Mailgun.API.V5.Accounts {
    public enum Request {}
}

extension Mailgun.API.V5.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var inactiveSessionTimeout: Int64?
        public var absoluteSessionTimeout: Int64?
        public var logoutRedirectUrl: String?

        public init(name: String? = nil, inactiveSessionTimeout: Int64? = nil, absoluteSessionTimeout: Int64? = nil, logoutRedirectUrl: String? = nil) {
            self.name = name
            self.inactiveSessionTimeout = inactiveSessionTimeout
            self.absoluteSessionTimeout = absoluteSessionTimeout
            self.logoutRedirectUrl = logoutRedirectUrl
        }
    }
}
