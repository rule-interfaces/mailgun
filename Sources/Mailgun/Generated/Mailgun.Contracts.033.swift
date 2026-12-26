public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public struct Ips: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public var ips: Mailgun.Path.V3.Domains.ItemStep2.Ips { .init(contract: contract, name: name) }
}
