public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V5.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HttpSigningKey: HttpSigningKey.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiHTTPSigningKey
            func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiHTTPSigningKey
        }
    }
}

extension MailgunContracts2.V5.Accounts.HttpSigningKey: HTTP.Interface {}

extension MailgunContracts2.V5.Accounts.HttpSigningKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v5/accounts/http_signing_key"
    }
}

extension MailgunContracts2.V5.Accounts.HttpSigningKey.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v5/accounts/http_signing_key"
    }
}
