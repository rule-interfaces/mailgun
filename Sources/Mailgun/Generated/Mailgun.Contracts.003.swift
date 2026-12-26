public import Mailgun_Types

extension Mailgun.Path {
    public struct V3: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path {
    public var v3: Mailgun.Path.V3 { .init(contract: contract) }
}
