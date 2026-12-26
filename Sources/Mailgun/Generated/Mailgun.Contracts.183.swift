import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts {
    public struct Settings: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts {
    public var settings: Mailgun.Path.V1.Alerts.Settings { .init(contract: contract) }
}

extension Mailgun.Path.V1.Alerts.Settings {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiSettingsResponse { try await self.contract.v1.alerts.settings.get() }
}
