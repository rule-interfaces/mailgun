public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1 {
    public struct Webhooks: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1 {
    public var webhooks: Mailgun.Path.V1.Webhooks { .init(contract: contract) }
}

extension Mailgun.Path.V1.Webhooks {
    public func get(webhookIds: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiAccountLevelWebhooksResp {
        try await self.contract.v1.webhooks.get(MailgunContracts2.V1.Webhooks.Request.GetQuery(webhookIds: webhookIds))
    }

    public func create(
        eventTypes: MailgunContracts2.V1.Webhooks.Request.Create.Values.EventTypes,
        url: String,
        description: String? = nil,
        excludeSubaccounts: Bool? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiCreateAccountLevelWebhookResp {
        try await self.contract.v1.webhooks.create(MailgunContracts2.V1.Webhooks.Request.Create(eventTypes: eventTypes, url: url, description: description, excludeSubaccounts: excludeSubaccounts))
    }

    public func delete(webhookIds: String? = nil, all: Bool? = nil) async throws(Mailgun.Failure) {
        try await self.contract.v1.webhooks.delete(MailgunContracts2.V1.Webhooks.Request.DeleteQuery(webhookIds: webhookIds, all: all))
    }
}
