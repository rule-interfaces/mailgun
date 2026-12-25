public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V5.Accounts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResendActivationEmail: ResendActivationEmail.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess
        }
    }
}

extension Mailgun.API.V5.Accounts.ResendActivationEmail: HTTP.Interface {}

extension Mailgun.API.V5.Accounts.ResendActivationEmail.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v5/accounts/resend_activation_email"
    }
}
