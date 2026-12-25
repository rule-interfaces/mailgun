public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiCreateAccountLevelWebhookResp: Hashable, Sendable, JSON.Coded {
        public var webhookId: String

        public init(webhookId: String) {
            self.webhookId = webhookId
        }
    }
}
