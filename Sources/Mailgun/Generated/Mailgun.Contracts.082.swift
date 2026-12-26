public import Mailgun_Types

extension Mailgun.Path.V3.Address {
    public struct Platform: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Address {
    public var platform: Mailgun.Path.V3.Address.Platform { .init(contract: contract) }
}
