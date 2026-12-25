public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V5.Accounts.Limit.Custom {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enable: Enable.Interface, Sendable {
        public protocol Interface {
            func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess
        }
    }
}

extension Mailgun.API.V5.Accounts.Limit.Custom.Enable: HTTP.Interface {}

extension Mailgun.API.V5.Accounts.Limit.Custom.Enable.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v5/accounts/limit/custom/enable"
    }
}
