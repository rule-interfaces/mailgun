public import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep {
    public struct Webhooks: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep {
    public var webhooks: Mailgun.Path.V3.Domains.ItemStep.Webhooks { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.Domains.ItemStep.Webhooks {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp { try await self.contract.v3.domains.webhooks.get(domain: self.domain) }

    public func create(id: MailgunContracts1.V3.Domains.Webhooks.Request.Create.Values.Id, url: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateDomainWebhookResp {
        try await self.contract.v3.domains.webhooks.create(domain: self.domain, MailgunContracts1.V3.Domains.Webhooks.Request.Create(id: id, url: url))
    }
}
