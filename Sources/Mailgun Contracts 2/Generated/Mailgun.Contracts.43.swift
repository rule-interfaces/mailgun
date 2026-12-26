public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Mailgun_Types

extension MailgunContracts2.V1.Alerts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MailgunContracts2.V1.Alerts.Settings.Events.Request.Create) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalSettingsEventSettings
            func replace(id: String, _ request: MailgunContracts2.V1.Alerts.Settings.Events.Request.Replace) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
            func delete(id: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement
        }
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Events: HTTP.Interface {}

extension MailgunContracts2.V1.Alerts.Settings.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/alerts/settings/events"
        HTTP.Body.json(MailgunContracts2.V1.Alerts.Settings.Events.Request.Create.self)
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Events.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/alerts/settings/events"
        \.id
        HTTP.Body.json(MailgunContracts2.V1.Alerts.Settings.Events.Request.Replace.self)
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Events.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/alerts/settings/events"
        \.id
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Events {
    public enum Request {}
}

extension MailgunContracts2.V1.Alerts.Settings.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var channel: String
        public var settings: MailgunContracts2.V1.Alerts.Settings.Events.Request.Create.Settings

        public init(eventType: String, channel: String, settings: MailgunContracts2.V1.Alerts.Settings.Events.Request.Create.Settings) {
            self.eventType = eventType
            self.channel = channel
            self.settings = settings
        }
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var channel: String
        public var settings: MailgunContracts2.V1.Alerts.Settings.Events.Request.Replace.Settings

        public init(eventType: String, channel: String, settings: MailgunContracts2.V1.Alerts.Settings.Events.Request.Replace.Settings) {
            self.eventType = eventType
            self.channel = channel
            self.settings = settings
        }
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Events.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var emails: [String]?
        public var channelIds: [String]?
        public var disabledChannelIds: [String: Mailgun.GithubComMailgunAlertsInternalSettingsDisabledChannel]?

        public init(url: String? = nil, emails: [String]? = nil, channelIds: [String]? = nil, disabledChannelIds: [String: Mailgun.GithubComMailgunAlertsInternalSettingsDisabledChannel]? = nil) {
            self.url = url
            self.emails = emails
            self.channelIds = channelIds
            self.disabledChannelIds = disabledChannelIds
        }
    }
}

extension MailgunContracts2.V1.Alerts.Settings.Events.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var emails: [String]?
        public var channelIds: [String]?
        public var disabledChannelIds: [String: Mailgun.GithubComMailgunAlertsInternalSettingsDisabledChannel]?

        public init(url: String? = nil, emails: [String]? = nil, channelIds: [String]? = nil, disabledChannelIds: [String: Mailgun.GithubComMailgunAlertsInternalSettingsDisabledChannel]? = nil) {
            self.url = url
            self.emails = emails
            self.channelIds = channelIds
            self.disabledChannelIds = disabledChannelIds
        }
    }
}
