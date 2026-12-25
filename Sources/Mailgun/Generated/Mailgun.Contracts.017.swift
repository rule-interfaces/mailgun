public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3.Domains.Tag {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func get(domain: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatTypesResponse
        }
    }
}

extension Mailgun.API.V3.Domains.Tag.Providers: HTTP.Interface {}

extension Mailgun.API.V3.Domains.Tag.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.domain
        "tag/providers"
    }
}
