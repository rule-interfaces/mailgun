public import Mailgun_Types

extension Mailgun.Path.V3.ItemStep {
    public struct Stats: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.ItemStep {
    public var stats: Mailgun.Path.V3.ItemStep.Stats { .init(contract: contract, domain: domain) }
}
