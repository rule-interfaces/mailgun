public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiAccountLevelWebhooksResp: Hashable, Sendable, JSON.Coded {
        public var webhooks: [Mailgun.GithubComMailgunDomainsHttpapiAccountLevelWebhookView]

        public init(webhooks: [Mailgun.GithubComMailgunDomainsHttpapiAccountLevelWebhookView]) {
            self.webhooks = webhooks
        }
    }
}
