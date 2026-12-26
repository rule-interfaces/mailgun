public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V5.Accounts.Limit.Custom {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enable: Enable.Interface, Sendable {
        public protocol Interface {
            func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess
        }
    }
}

extension MailgunContracts2.V5.Accounts.Limit.Custom.Enable: HTTP.Interface {}

extension MailgunContracts2.V5.Accounts.Limit.Custom.Enable.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v5/accounts/limit/custom/enable"
    }
}
