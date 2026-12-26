public import Mailgun_Types

extension Mailgun.Path.V1 {
    public struct Thresholds: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1 {
    public var thresholds: Mailgun.Path.V1.Thresholds { .init(contract: contract) }
}
