public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mailgun.API.V1.Alerts.Slack {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Mailgun.API.V1.Alerts.Slack.Test.Request.Create) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension Mailgun.API.V1.Alerts.Slack.Test: HTTP.Interface {}

extension Mailgun.API.V1.Alerts.Slack.Test.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/alerts/slack/test"
        HTTP.Body.json(Mailgun.API.V1.Alerts.Slack.Test.Request.Create.self)
    }
}

extension Mailgun.API.V1.Alerts.Slack.Test {
    public enum Request {}
}

extension Mailgun.API.V1.Alerts.Slack.Test.Request {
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
