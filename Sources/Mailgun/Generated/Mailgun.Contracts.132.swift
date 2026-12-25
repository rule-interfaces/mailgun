public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Mailgun.API.V1.Alerts.Slack {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            func delete() async throws(Mailgun.Failure)
        }
    }
}

extension Mailgun.API.V1.Alerts.Slack.Oauth: HTTP.Interface {}

extension Mailgun.API.V1.Alerts.Slack.Oauth.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/alerts/slack/oauth"
    }
}
