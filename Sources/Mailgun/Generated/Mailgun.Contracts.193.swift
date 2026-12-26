public import Mailgun_Types

extension Mailgun.Path.V1.Alerts {
    public struct Slack: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts {
    public var slack: Mailgun.Path.V1.Alerts.Slack { .init(contract: contract) }
}
