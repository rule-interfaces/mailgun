public import Mailgun_Types

extension Mailgun.Path.V3.Ips {
    public struct Account: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Ips {
    public var account: Mailgun.Path.V3.Ips.Account { .init(contract: contract) }
}
