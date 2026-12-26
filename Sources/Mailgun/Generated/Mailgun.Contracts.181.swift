public import Mailgun_Types

extension Mailgun.Path.V1 {
    public struct Alerts: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1 {
    public var alerts: Mailgun.Path.V1.Alerts { .init(contract: contract) }
}
