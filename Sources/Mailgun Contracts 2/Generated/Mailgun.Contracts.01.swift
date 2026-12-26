public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V4.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func replace(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiVerifyDomainResponse
        }
    }
}

extension MailgunContracts2.V4.Domains.Verify: HTTP.Interface {}

extension MailgunContracts2.V4.Domains.Verify.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/domains"
        \.name
        "verify"
    }
}
