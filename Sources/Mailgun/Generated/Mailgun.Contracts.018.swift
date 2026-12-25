public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Mailgun.API.V3.Domains.Tag {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Countries: Countries.Interface, Sendable {
        public protocol Interface {
            func get(domain: String) async throws(Mailgun.Failure)
        }
    }
}

extension Mailgun.API.V3.Domains.Tag.Countries: HTTP.Interface {}

extension Mailgun.API.V3.Domains.Tag.Countries.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.domain
        "tag/countries"
    }
}

extension Mailgun.API.V3.Domains {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tag: Tag.Interface, Sendable {
        public protocol Interface {
            var devices: Mailgun.API.V3.Domains.Tag.Devices { get }
            var providers: Mailgun.API.V3.Domains.Tag.Providers { get }
            var countries: Mailgun.API.V3.Domains.Tag.Countries { get }
        }
    }
}

extension Mailgun.API.V3.Domains.Tag: HTTP.Interface {}
