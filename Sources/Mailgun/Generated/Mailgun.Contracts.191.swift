public import Mailgun_Types

extension Mailgun.Path.V1.Alerts {
    public struct Email: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Alerts {
    public var email: Mailgun.Path.V1.Alerts.Email { .init(contract: contract) }
}
