public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Mailgun.API.V1.Alerts.Settings {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            func replace(_ request: Mailgun.API.V1.Alerts.Settings.Slack.Request.Replace) async throws(Mailgun.Failure)
            func delete() async throws(Mailgun.Failure)
        }
    }
}

extension Mailgun.API.V1.Alerts.Settings.Slack: HTTP.Interface {}

extension Mailgun.API.V1.Alerts.Settings.Slack.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/alerts/settings/slack"
        HTTP.Body.json(Mailgun.API.V1.Alerts.Settings.Slack.Request.Replace.self)
    }
}

extension Mailgun.API.V1.Alerts.Settings.Slack.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/alerts/settings/slack"
    }
}

extension Mailgun.API.V1.Alerts.Settings.Slack {
    public enum Request {}
}

extension Mailgun.API.V1.Alerts.Settings.Slack.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var teamId: String?
        public var teamName: String?
        public var scope: String?

        public init(token: String, teamId: String? = nil, teamName: String? = nil, scope: String? = nil) {
            self.token = token
            self.teamId = teamId
            self.teamName = teamName
            self.scope = scope
        }
    }
}
