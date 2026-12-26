public import Mailgun_Types

extension Mailgun.Path {
    public struct V4: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path {
    public var v4: Mailgun.Path.V4 { .init(contract: contract) }
}
