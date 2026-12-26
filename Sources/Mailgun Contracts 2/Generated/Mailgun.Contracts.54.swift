public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Mailgun_Types

extension MailgunContracts2.V1.Alerts.Slack {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiSlackChannel
            func get(_ query: MailgunContracts2.V1.Alerts.Slack.Channels.Request.GetQuery) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiListSlackChannelsResp
        }
    }
}

extension MailgunContracts2.V1.Alerts.Slack.Channels: HTTP.Interface {}

extension MailgunContracts2.V1.Alerts.Slack.Channels.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/alerts/slack/channels"
        \.id
    }
}

extension MailgunContracts2.V1.Alerts.Slack.Channels.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/alerts/slack/channels"
        HTTP.Query.form(MailgunContracts2.V1.Alerts.Slack.Channels.Request.GetQuery.self)
    }
}

extension MailgunContracts2.V1.Alerts.Slack.Channels {
    public enum Request {}
}

extension MailgunContracts2.V1.Alerts.Slack.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: String?
        public var limit: Int64?

        public init(page: String? = nil, limit: Int64? = nil) {
            self.page = page
            self.limit = limit
        }
    }
}
