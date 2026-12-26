public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct Domains: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3 {
    public var domains: Mailgun.Path.V3.Domains { .init(contract: contract) }
}
