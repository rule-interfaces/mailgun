import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Settings {
    public struct Slack: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts.Settings {
    public var slack: Mailgun.Path.V1.Alerts.Settings.Slack { .init(contract: contract) }
}

extension Mailgun.Path.V1.Alerts.Settings.Slack {
    public func replace(token: String, teamId: String? = nil, teamName: String? = nil, scope: String? = nil) async throws(Mailgun.Failure) {
        try await self.contract.v1.alerts.settings.slack.replace(MailgunContracts2.V1.Alerts.Settings.Slack.Request.Replace(token: token, teamId: teamId, teamName: teamName, scope: scope))
    }

    public func delete() async throws(Mailgun.Failure) { try await self.contract.v1.alerts.settings.slack.delete() }
}
