public import Mailgun_Types

extension Mailgun.Path.V3.Address {
    public struct Private: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Address {
    public var `private`: Mailgun.Path.V3.Address.Private { .init(contract: contract) }
}
