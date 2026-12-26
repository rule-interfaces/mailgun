public import Mailgun_Types

extension Mailgun.Path.V3.Domains.Item {
    public struct Webhooks: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Domains.Item {
    public var webhooks: Mailgun.Path.V3.Domains.Item.Webhooks { .init(contract: contract, domainName: domainName) }
}
