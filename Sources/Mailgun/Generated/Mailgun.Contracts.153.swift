public import Mailgun_Types

extension Mailgun.Path.V1 {
    public struct Dkim: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1 {
    public var dkim: Mailgun.Path.V1.Dkim { .init(contract: contract) }
}
