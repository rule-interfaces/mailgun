public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V3.Domains {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tracking: Tracking.Interface, Sendable {
        public protocol Interface {
            var click: Mailgun.API.V3.Domains.Tracking.Click { get }
            var open: Mailgun.API.V3.Domains.Tracking.Open { get }
            var unsubscribe: Mailgun.API.V3.Domains.Tracking.Unsubscribe { get }
            func get(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetDomainTrackingResp
        }
    }
}

extension Mailgun.API.V3.Domains.Tracking: HTTP.Interface {}

extension Mailgun.API.V3.Domains.Tracking.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/domains"
        \.name
        "tracking"
    }
}
