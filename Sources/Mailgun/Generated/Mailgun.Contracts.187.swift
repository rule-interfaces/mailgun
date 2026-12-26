public import Mailgun_Types

extension Mailgun.Path.V1.Alerts.Settings {
    public struct Webhooks: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts.Settings {
    public var webhooks: Mailgun.Path.V1.Alerts.Settings.Webhooks { .init(contract: contract) }
}
