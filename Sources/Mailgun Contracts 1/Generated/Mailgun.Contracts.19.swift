public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Mailgun_Types

extension MailgunContracts1.V3.Domains.Tag {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Countries: Countries.Interface, Sendable {
        public protocol Interface {
            func get(domain: String) async throws(Mailgun.Failure)
        }
    }
}

extension MailgunContracts1.V3.Domains.Tag.Countries: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.Tag.Countries.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.domain
        "tag/countries"
    }
}
