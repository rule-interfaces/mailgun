public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V2 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct X509: X509.Interface, Sendable {
        public protocol Interface {
            var status: Mailgun.API.V2.X509.Status { get }
            func update(domain: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTerminatorHttpapiGenerateResponse
            func replace(domain: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTerminatorHttpapiGenerateResponse
        }
    }
}

extension Mailgun.API.V2.X509: HTTP.Interface {}

extension Mailgun.API.V2.X509.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/x509"
        \.domain
    }
}

extension Mailgun.API.V2.X509.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/x509"
        \.domain
    }
}
