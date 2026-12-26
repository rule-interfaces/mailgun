public import Mailgun_Types

extension Mailgun.Path.V5.Accounts.Limit {
    public struct Custom: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Accounts.Limit {
    public var custom: Mailgun.Path.V5.Accounts.Limit.Custom { .init(contract: contract) }
}
