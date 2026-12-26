import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Slack {
    public struct Channels: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts.Slack {
    public var channels: Mailgun.Path.V1.Alerts.Slack.Channels { .init(contract: contract) }
}

extension Mailgun.Path.V1.Alerts.Slack.Channels {
    public func get(page: String? = nil, limit: Int64? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAlertsInternalApiListSlackChannelsResp {
        try await self.contract.v1.alerts.slack.channels.get(MailgunContracts2.V1.Alerts.Slack.Channels.Request.GetQuery(page: page, limit: limit))
    }
}
