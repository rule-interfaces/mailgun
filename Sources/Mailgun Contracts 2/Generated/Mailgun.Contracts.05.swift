public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V4.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var activate: MailgunContracts2.V4.Domains.Keys.Activate { get }
            var deactivate: MailgunContracts2.V4.Domains.Keys.Deactivate { get }
            func get(authorityName: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiAuthorityKeysResponse
        }
    }
}

extension MailgunContracts2.V4.Domains.Keys: HTTP.Interface {}

extension MailgunContracts2.V4.Domains.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v4/domains"
        \.authorityName
        "keys"
    }
}
