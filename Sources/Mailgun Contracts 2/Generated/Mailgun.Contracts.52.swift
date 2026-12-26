public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V1.Alerts.Slack {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MailgunContracts2.V1.Alerts.Slack.Test.Request.Create) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts2.V1.Alerts.Slack.Test: HTTP.Interface {}

extension MailgunContracts2.V1.Alerts.Slack.Test.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/alerts/slack/test"
        HTTP.Body.json(MailgunContracts2.V1.Alerts.Slack.Test.Request.Create.self)
    }
}

extension MailgunContracts2.V1.Alerts.Slack.Test {
    public enum Request {}
}

extension MailgunContracts2.V1.Alerts.Slack.Test.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var channelIds: [String]?

        public init(eventType: String, channelIds: [String]? = nil) {
            self.eventType = eventType
            self.channelIds = channelIds
        }
    }
}
