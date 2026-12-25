public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Mailgun.API.V1.Alerts.Settings.Webhooks {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SigningKey: SigningKey.Interface, Sendable {
        public protocol Interface {
            func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiResetWebhooksSigningKeyResp
        }
    }
}

extension Mailgun.API.V1.Alerts.Settings.Webhooks.SigningKey: HTTP.Interface {}

extension Mailgun.API.V1.Alerts.Settings.Webhooks.SigningKey.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/alerts/settings/webhooks/signing_key"
    }
}
