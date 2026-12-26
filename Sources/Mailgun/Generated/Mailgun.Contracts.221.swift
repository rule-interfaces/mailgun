public import Mailgun_Types

extension Mailgun.Path.V5 {
    public struct Sandbox: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5 {
    public var sandbox: Mailgun.Path.V5.Sandbox { .init(contract: contract) }
}
