public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V1.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var events: MailgunContracts2.V1.Alerts.Settings.Events { get }
            var slack: MailgunContracts2.V1.Alerts.Settings.Slack { get }
            var webhooks: MailgunContracts2.V1.Alerts.Settings.Webhooks { get }
            func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiSettingsResponse
        }
    }
}

extension MailgunContracts2.V1.Alerts.Settings: HTTP.Interface {}

extension MailgunContracts2.V1.Alerts.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/alerts/settings"
    }
}
