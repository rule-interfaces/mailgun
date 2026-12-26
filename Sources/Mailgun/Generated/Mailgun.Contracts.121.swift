public import Mailgun_Types

extension Mailgun.Path.V3.ItemStep {
    public struct Aggregates: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.ItemStep {
    public var aggregates: Mailgun.Path.V3.ItemStep.Aggregates { .init(contract: contract, domain: domain) }
}
