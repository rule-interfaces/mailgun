import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Settings.Webhooks {
    public struct SigningKey: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts.Settings.Webhooks {
    public var signingKey: Mailgun.Path.V1.Alerts.Settings.Webhooks.SigningKey { .init(contract: contract) }
}

extension Mailgun.Path.V1.Alerts.Settings.Webhooks.SigningKey {
    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiResetWebhooksSigningKeyResp {
        try await self.contract.v1.alerts.settings.webhooks.signingKey.replace()
    }
}
