public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MailgunContracts2.V1.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            var test: MailgunContracts2.V1.Alerts.Slack.Test { get }
            var oauth: MailgunContracts2.V1.Alerts.Slack.Oauth { get }
            var channels: MailgunContracts2.V1.Alerts.Slack.Channels { get }
        }
    }
}

extension MailgunContracts2.V1.Alerts.Slack: HTTP.Interface {}
