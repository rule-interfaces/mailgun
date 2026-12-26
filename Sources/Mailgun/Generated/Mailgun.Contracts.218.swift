public import Mailgun_Types

extension Mailgun.Path.V5.Accounts.Subaccount.Limit {
    public struct Custom: Sendable {
        package let contract: MailgunContracts.API
        package let subaccountId: String
    }
}

extension Mailgun.Path.V5.Accounts.Subaccount.Limit {
    public var custom: Mailgun.Path.V5.Accounts.Subaccount.Limit.Custom { .init(contract: contract, subaccountId: subaccountId) }
}
