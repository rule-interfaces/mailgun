public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct Stats: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3 {
    public var stats: Mailgun.Path.V3.Stats { .init(contract: contract) }
}
