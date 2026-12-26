public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAlertsInternalApiSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var events: [Mailgun.GithubComMailgunAlertsInternalSettingsEventSettings]
        public var webhooks: Mailgun.GithubComMailgunAlertsInternalSettingsWebhooks
        public var slack: Mailgun.GithubComMailgunAlertsInternalSettingsSlack

        public init(
            events: [Mailgun.GithubComMailgunAlertsInternalSettingsEventSettings],
            webhooks: Mailgun.GithubComMailgunAlertsInternalSettingsWebhooks,
            slack: Mailgun.GithubComMailgunAlertsInternalSettingsSlack
        ) {
            self.events = events
            self.webhooks = webhooks
            self.slack = slack
        }
    }
}
