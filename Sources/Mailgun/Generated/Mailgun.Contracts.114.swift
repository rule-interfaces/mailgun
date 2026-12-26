public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct ItemStep: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3 {
    public func callAsFunction(_ domain: String) -> Mailgun.Path.V3.ItemStep { .init(contract: contract, domain: domain) }
}
