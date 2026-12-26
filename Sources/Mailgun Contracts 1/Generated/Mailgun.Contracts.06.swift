public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts1.V3.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tracking: Tracking.Interface, Sendable {
        public protocol Interface {
            var click: MailgunContracts1.V3.Domains.Tracking.Click { get }
            var open: MailgunContracts1.V3.Domains.Tracking.Open { get }
            var unsubscribe: MailgunContracts1.V3.Domains.Tracking.Unsubscribe { get }
            func get(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetDomainTrackingResp
        }
    }
}

extension MailgunContracts1.V3.Domains.Tracking: HTTP.Interface {}

extension MailgunContracts1.V3.Domains.Tracking.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.name
        "tracking"
    }
}
