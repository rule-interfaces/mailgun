public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep {
    public struct Tag: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep {
    public var tag: Mailgun.Path.V3.Domains.ItemStep.Tag { .init(contract: contract, domain: domain) }
}
