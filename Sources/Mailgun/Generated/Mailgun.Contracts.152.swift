public import Mailgun_Types

extension Mailgun.Path {
    public struct V1: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path {
    public var v1: Mailgun.Path.V1 { .init(contract: contract) }
}
