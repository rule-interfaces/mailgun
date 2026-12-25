public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3.Domains.Limits {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tag: Tag.Interface, Sendable {
        public protocol Interface {
            func get(domain: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutModelTypesTagLimitItem
        }
    }
}

extension Mailgun.API.V3.Domains.Limits.Tag: HTTP.Interface {}

extension Mailgun.API.V3.Domains.Limits.Tag.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.domain
        "limits/tag"
    }
}

extension Mailgun.API.V3.Domains {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            var tag: Mailgun.API.V3.Domains.Limits.Tag { get }
        }
    }
}

extension Mailgun.API.V3.Domains.Limits: HTTP.Interface {}
