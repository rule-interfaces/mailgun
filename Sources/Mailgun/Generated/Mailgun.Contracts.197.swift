import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Slack.Channels {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let id: String
    }
}

extension Mailgun.Path.V1.Alerts.Slack.Channels {
    public func callAsFunction(_ id: String) -> Mailgun.Path.V1.Alerts.Slack.Channels.Item { .init(contract: contract, id: id) }
}

extension Mailgun.Path.V1.Alerts.Slack.Channels.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiSlackChannel { try await self.contract.v1.alerts.slack.channels.get(id: self.id) }
}
