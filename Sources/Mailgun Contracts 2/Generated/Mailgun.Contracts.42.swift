public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V1.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiListAlertsEventsResp
        }
    }
}

extension MailgunContracts2.V1.Alerts.Events: HTTP.Interface {}

extension MailgunContracts2.V1.Alerts.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/alerts/events"
    }
}
