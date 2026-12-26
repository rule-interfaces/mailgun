public import Mailgun_Types

extension Mailgun.Path.V5.Accounts.Subaccount {
    public struct Limit: Sendable {
        package let contract: MailgunContracts.API
        package let subaccountId: String
    }
}

extension Mailgun.Path.V5.Accounts.Subaccount {
    public var limit: Mailgun.Path.V5.Accounts.Subaccount.Limit { .init(contract: contract, subaccountId: subaccountId) }
}
