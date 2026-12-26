public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public struct Pool: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public var pool: Mailgun.Path.V3.Domains.ItemStep2.Pool { .init(contract: contract, name: name) }
}
