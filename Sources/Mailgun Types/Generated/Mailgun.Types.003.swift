public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp: Hashable, Sendable, JSON.Coded {
        public var webhooks: Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp.Webhooks

        public init(webhooks: Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp.Webhooks) {
            self.webhooks = webhooks
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhooks: Hashable, Sendable, JSON.Coded {
        public var accepted: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs?
        public var delivered: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs?
        public var opened: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs?
        public var clicked: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs?
        public var unsubscribed: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs?
        public var complained: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs?
        public var temporaryFail: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs?
        public var permanentFail: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs?

        public init(
            accepted: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs? = nil,
            delivered: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs? = nil,
            opened: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs? = nil,
            clicked: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs? = nil,
            unsubscribed: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs? = nil,
            complained: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs? = nil,
            temporaryFail: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs? = nil,
            permanentFail: Mailgun.GithubComMailgunDomainsHttpapiWebhookURLs? = nil
        ) {
            self.accepted = accepted
            self.delivered = delivered
            self.opened = opened
            self.clicked = clicked
            self.unsubscribed = unsubscribed
            self.complained = complained
            self.temporaryFail = temporaryFail
            self.permanentFail = permanentFail
        }
    }
}
