public import Mailgun_Types

extension Mailgun.Path.V2 {
    public struct Thresholds: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V2 {
    public var thresholds: Mailgun.Path.V2.Thresholds { .init(contract: contract) }
}
