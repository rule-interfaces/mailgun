public import Mailgun_Types

extension Mailgun.Path.V3.Ips {
    public struct Domain: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Ips {
    public var domain: Mailgun.Path.V3.Ips.Domain { .init(contract: contract) }
}
