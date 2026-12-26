public import Mailgun_Types

extension Mailgun.Path {
    public struct V2: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path {
    public var v2: Mailgun.Path.V2 { .init(contract: contract) }
}
