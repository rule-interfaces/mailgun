public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Mailgun.API.V1.Alerts {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            var test: Mailgun.API.V1.Alerts.Slack.Test { get }
            var oauth: Mailgun.API.V1.Alerts.Slack.Oauth { get }
            var channels: Mailgun.API.V1.Alerts.Slack.Channels { get }
        }
    }
}

extension Mailgun.API.V1.Alerts.Slack: HTTP.Interface {}
