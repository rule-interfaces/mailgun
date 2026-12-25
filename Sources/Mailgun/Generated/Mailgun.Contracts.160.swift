public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V2.X509 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(domain: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTerminatorHttpapiStatusResponse
        }
    }
}

extension Mailgun.API.V2.X509.Status: HTTP.Interface {}

extension Mailgun.API.V2.X509.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/x509"
        \.domain
        "status"
    }
}
