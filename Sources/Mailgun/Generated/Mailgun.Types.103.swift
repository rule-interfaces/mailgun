public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAlertsInternalSettingsEventSettings: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var channel: String
        public var settings: Mailgun.GithubComMailgunAlertsInternalSettingsEventSettings.Settings
        public var id: String?
        public var disabledAt: String?

        public init(eventType: String, channel: String, settings: Mailgun.GithubComMailgunAlertsInternalSettingsEventSettings.Settings, id: String? = nil, disabledAt: String? = nil) {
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
