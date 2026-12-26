public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1 {
    public struct Webhook: Sendable {
        package let contract: MailgunContracts.API
        package let webhookId: String
    }
}

extension Mailgun.Path.V1 {
    public func webhook(_ webhookId: String) -> Mailgun.Path.V1.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension Mailgun.Path.V1.Webhook {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiAccountLevelWebhookView { try await self.contract.v1.webhooks.get(webhookId: self.webhookId) }

    public func replace(
        eventTypes: MailgunContracts2.V1.Webhooks.Request.Replace.Values.EventTypes,
        url: String,
        description: String? = nil,
        excludeSubaccounts: Bool? = nil
    ) async throws(Mailgun.Failure) {
        try await self.contract.v1.webhooks.replace(
            webhookId: self.webhookId,
            MailgunContracts2.V1.Webhooks.Request.Replace(eventTypes: eventTypes, url: url, description: description, excludeSubaccounts: excludeSubaccounts)
        )
    }

    public func delete() async throws(Mailgun.Failure) { try await self.contract.v1.webhooks.delete(webhookId: self.webhookId) }
}
