public import Mailgun_Types

extension Mailgun.Path.V1 {
    public struct Analytics: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1 {
    public var analytics: Mailgun.Path.V1.Analytics { .init(contract: contract) }
}
