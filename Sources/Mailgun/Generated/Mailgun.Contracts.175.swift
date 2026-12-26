public import Mailgun_Types

extension Mailgun.Path.V1.Thresholds {
    public struct Alerts: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Thresholds {
    public var alerts: Mailgun.Path.V1.Thresholds.Alerts { .init(contract: contract) }
}
