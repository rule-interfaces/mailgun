public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiCreateDomainWebhookResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var webhook: Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp.Webhook

        public init(message: String, webhook: Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp.Webhook) {
            self.message = message
            self.webhook = webhook
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public var urls: [String]?

        public init(urls: [String]? = nil) {
            self.urls = urls
        }
    }
}
