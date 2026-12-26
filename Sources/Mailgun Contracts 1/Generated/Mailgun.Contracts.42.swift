public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Envelopes: Envelopes.Interface, Sendable {
        public protocol Interface {
            func delete(domainName: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts1.V3.Envelopes: HTTP.Interface {}

extension MailgunContracts1.V3.Envelopes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v3/domains/{}", "v3/forwards/{}", "v3/ip_pools/{}", "v3/ip_warmups/{}", "v3/lists/{}", "v3/routes/{}")
        "v3"
        \.domainName
        "envelopes"
    }
}
