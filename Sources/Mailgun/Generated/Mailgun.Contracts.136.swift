public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V1.Keys {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunCerberusKeysPublicKeyResp
        }
    }
}

extension Mailgun.API.V1.Keys.Public: HTTP.Interface {}

extension Mailgun.API.V1.Keys.Public.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/keys/public"
    }
}
