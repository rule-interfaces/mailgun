public import Coder
public import IETF_RFC_3986
public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Domain {
    public struct Webhooks: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V4.Domain {
    public var webhooks: Mailgun.Path.V4.Domain.Webhooks { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V4.Domain.Webhooks {
    public func create(
        url: String,
        eventTypes: MailgunContracts2.V4.Domains.Webhooks.Request.Create.EventTypes
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp {
        try await self.contract.v4.domains.webhooks.create(domain: self.domain, MailgunContracts2.V4.Domains.Webhooks.Request.Create(url: url, eventTypes: eventTypes))
    }

    public func replace(
        url: String,
        eventTypes: MailgunContracts2.V4.Domains.Webhooks.Request.Replace.EventTypes
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp {
        try await self.contract.v4.domains.webhooks.replace(domain: self.domain, MailgunContracts2.V4.Domains.Webhooks.Request.Replace(url: url, eventTypes: eventTypes))
    }

    public func delete(url: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiGetAllDomainWebhooksResp {
        try await self.contract.v4.domains.webhooks.delete(domain: self.domain, MailgunContracts2.V4.Domains.Webhooks.Request.DeleteQuery(url: url))
    }
}
