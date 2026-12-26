public import Mailgun_Types

extension Mailgun.Path.V3.Domains {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
    }
}

extension Mailgun.Path.V3.Domains {
    public func callAsFunction(_ domainName: String) -> Mailgun.Path.V3.Domains.Item { .init(contract: contract, domainName: domainName) }
}
