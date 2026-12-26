import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.Item {
    public struct Webhook: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let webhookName: String
    }
}

extension Mailgun.Path.V3.Domains.Item {
    public func webhook(_ webhookName: String) -> Mailgun.Path.V3.Domains.Item.Webhook { .init(contract: contract, domainName: domainName, webhookName: webhookName) }
}

extension Mailgun.Path.V3.Domains.Item.Webhook {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetDomainWebhookResp {
        try await self.contract.v3.domains.webhooks.get(domainName: self.domainName, webhookName: self.webhookName)
    }

    public func replace(url: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp {
        try await self.contract.v3.domains.webhooks.replace(domainName: self.domainName, webhookName: self.webhookName, MailgunContracts1.V3.Domains.Webhooks.Request.Replace(url: url))
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp {
        try await self.contract.v3.domains.webhooks.delete(domainName: self.domainName, webhookName: self.webhookName)
    }
}
