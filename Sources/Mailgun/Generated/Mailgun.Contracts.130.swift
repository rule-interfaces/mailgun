public import Mailgun_Types

extension Mailgun.Path.V4 {
    public struct Address: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V4 {
    public var address: Mailgun.Path.V4.Address { .init(contract: contract) }
}
