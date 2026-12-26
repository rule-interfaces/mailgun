public import Mailgun_Types

extension Mailgun.Path.V3.Domains {
    public struct All: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Domains {
    public var all: Mailgun.Path.V3.Domains.All { .init(contract: contract) }
}
