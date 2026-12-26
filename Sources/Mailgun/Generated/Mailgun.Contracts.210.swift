public import Mailgun_Types

extension Mailgun.Path.V5.Accounts {
    public struct Limit: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Accounts {
    public var limit: Mailgun.Path.V5.Accounts.Limit { .init(contract: contract) }
}
