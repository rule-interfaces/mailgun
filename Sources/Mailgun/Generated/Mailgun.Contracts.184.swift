public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Settings {
    public struct Events: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts.Settings {
    public var events: Mailgun.Path.V1.Alerts.Settings.Events { .init(contract: contract) }
}

extension Mailgun.Path.V1.Alerts.Settings.Events {
    public func create(
        eventType: String,
        channel: String,
        settings: MailgunContracts2.V1.Alerts.Settings.Events.Request.Create.Settings
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalSettingsEventSettings {
        try await self.contract.v1.alerts.settings.events.create(MailgunContracts2.V1.Alerts.Settings.Events.Request.Create(eventType: eventType, channel: channel, settings: settings))
    }
}
