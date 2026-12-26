public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct Address: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3 {
    public var address: Mailgun.Path.V3.Address { .init(contract: contract) }
}
