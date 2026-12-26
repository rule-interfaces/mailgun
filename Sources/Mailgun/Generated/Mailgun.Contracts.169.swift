public import Mailgun_Types

extension Mailgun.Path.V1.Analytics {
    public struct Usage: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.Analytics {
    public var usage: Mailgun.Path.V1.Analytics.Usage { .init(contract: contract) }
}
