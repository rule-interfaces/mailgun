public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Settings.Events {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let id: String
    }
}

extension Mailgun.Path.V1.Alerts.Settings.Events {
    public func callAsFunction(_ id: String) -> Mailgun.Path.V1.Alerts.Settings.Events.Item { .init(contract: contract, id: id) }
}

extension Mailgun.Path.V1.Alerts.Settings.Events.Item {
    public func replace(eventType: String, channel: String, settings: MailgunContracts2.V1.Alerts.Settings.Events.Request.Replace.Settings) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v1.alerts.settings.events.replace(id: self.id, MailgunContracts2.V1.Alerts.Settings.Events.Request.Replace(eventType: eventType, channel: channel, settings: settings))
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v1.alerts.settings.events.delete(id: self.id) }
}
