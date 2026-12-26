public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V1.Alerts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            func replace(_ request: MailgunContracts2.V1.Alerts.Settings.Slack.Request.Replace) async throws(Mailgun.Failure)
            func delete() async throws(Mailgun.Failure)
        }
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Slack: HTTP.Interface {}

extension MailgunContracts2.V1.Alerts.Settings.Slack.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/alerts/settings/slack"
        HTTP.Body.json(MailgunContracts2.V1.Alerts.Settings.Slack.Request.Replace.self)
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Slack.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/alerts/settings/slack"
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Slack {
    public enum Request {}
}

extension MailgunContracts2.V1.Alerts.Settings.Slack.Request {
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
