public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V4.Domains.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func replace(authorityName: String, selector: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainKeyResp
        }
    }
}

extension MailgunContracts2.V4.Domains.Keys.Deactivate: HTTP.Interface {}

extension MailgunContracts2.V4.Domains.Keys.Deactivate.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v4/domains"
        \.authorityName
        "keys"
        \.selector
        "deactivate"
    }
}
