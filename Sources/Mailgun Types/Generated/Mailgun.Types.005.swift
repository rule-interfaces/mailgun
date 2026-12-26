public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiGetDomainWebhookResp: Hashable, Sendable, JSON.Coded {
        public var webhook: Mailgun.GithubComMailgunDomainsHttpapiGetDomainWebhookResp.Webhook

        public init(webhook: Mailgun.GithubComMailgunDomainsHttpapiGetDomainWebhookResp.Webhook) {
            self.webhook = webhook
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiGetDomainWebhookResp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public var urls: [String]?

        public init(urls: [String]? = nil) {
            self.urls = urls
        }
    }
}
