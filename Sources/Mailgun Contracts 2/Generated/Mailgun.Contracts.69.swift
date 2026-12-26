public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V5.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResendActivationEmail: ResendActivationEmail.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess
        }
    }
}

extension MailgunContracts2.V5.Accounts.ResendActivationEmail: HTTP.Interface {}

extension MailgunContracts2.V5.Accounts.ResendActivationEmail.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v5/accounts/resend_activation_email"
    }
}
