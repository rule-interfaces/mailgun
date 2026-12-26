public import Mailgun_Types

extension Mailgun.Path.V4 {
    public struct Domain: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V4 {
    public func domain(_ domain: String) -> Mailgun.Path.V4.Domain { .init(contract: contract, domain: domain) }
}
