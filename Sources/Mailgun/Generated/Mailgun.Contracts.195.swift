import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Slack {
    public struct Oauth: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts.Slack {
    public var oauth: Mailgun.Path.V1.Alerts.Slack.Oauth { .init(contract: contract) }
}

extension Mailgun.Path.V1.Alerts.Slack.Oauth {
    public func delete() async throws(Mailgun.Failure) { try await self.contract.v1.alerts.slack.oauth.delete() }
}
