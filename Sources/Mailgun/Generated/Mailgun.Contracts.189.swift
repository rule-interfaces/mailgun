public import Mailgun_Types

extension Mailgun.Path.V1.Alerts {
    public struct Webhooks: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts {
    public var webhooks: Mailgun.Path.V1.Alerts.Webhooks { .init(contract: contract) }
}
