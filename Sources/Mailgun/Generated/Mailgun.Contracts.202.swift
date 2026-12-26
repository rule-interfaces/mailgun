public import Mailgun_Types

extension Mailgun.Path {
    public struct V5: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path {
    public var v5: Mailgun.Path.V5 { .init(contract: contract) }
}
