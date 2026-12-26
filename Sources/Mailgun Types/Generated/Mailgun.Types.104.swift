public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAlertsInternalSettingsEventSettings: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var channel: String
        public var settings: Mailgun.GithubComMailgunAlertsInternalSettingsEventSettings.Settings
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            eventType: String,
            channel: String,
            settings: Mailgun.GithubComMailgunAlertsInternalSettingsEventSettings.Settings,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.eventType = eventType
            self.channel = channel
            self.settings = settings
            self.id = id
            self.disabledAt = disabledAt
        }
    }
}

extension Mailgun.GithubComMailgunAlertsInternalSettingsEventSettings {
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
