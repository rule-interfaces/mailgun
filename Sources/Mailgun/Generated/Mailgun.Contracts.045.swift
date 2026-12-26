public import Mailgun_Types

extension Mailgun.Path.V3.Ips {
    public struct Details: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Ips {
    public var details: Mailgun.Path.V3.Ips.Details { .init(contract: contract) }
}
