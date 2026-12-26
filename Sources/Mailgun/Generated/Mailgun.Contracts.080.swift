public import Mailgun_Types

extension Mailgun.Path.V3.Address {
    public struct Public: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Address {
    public var `public`: Mailgun.Path.V3.Address.Public { .init(contract: contract) }
}
