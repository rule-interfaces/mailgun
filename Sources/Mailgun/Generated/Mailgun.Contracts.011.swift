public import Mailgun_Types

extension Mailgun.Path.V3.Domains.Item {
    public struct Messages: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Domains.Item {
    public var messages: Mailgun.Path.V3.Domains.Item.Messages { .init(contract: contract, domainName: domainName) }
}
