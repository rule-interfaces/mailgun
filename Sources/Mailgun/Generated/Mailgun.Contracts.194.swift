import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Slack {
    public struct Test: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts.Slack {
    public var test: Mailgun.Path.V1.Alerts.Slack.Test { .init(contract: contract) }
}

extension Mailgun.Path.V1.Alerts.Slack.Test {
    public func create(eventType: String, channelIds: [String]? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v1.alerts.slack.test.create(MailgunContracts2.V1.Alerts.Slack.Test.Request.Create(eventType: eventType, channelIds: channelIds))
    }
}
