public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep {
    public struct Limits: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep {
    public var limits: Mailgun.Path.V3.Domains.ItemStep.Limits { .init(contract: contract, domain: domain) }
}
