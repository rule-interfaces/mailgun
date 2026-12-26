public import Mailgun_Types

extension Mailgun.Path.V3.Ips {
    public struct Request: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Ips {
    public var request: Mailgun.Path.V3.Ips.Request { .init(contract: contract) }
}
