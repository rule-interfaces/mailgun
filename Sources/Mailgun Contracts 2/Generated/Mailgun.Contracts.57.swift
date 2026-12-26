public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V1.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusKeysPublicKeyResp
        }
    }
}

extension MailgunContracts2.V1.Keys.Public: HTTP.Interface {}

extension MailgunContracts2.V1.Keys.Public.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/keys/public"
    }
}
