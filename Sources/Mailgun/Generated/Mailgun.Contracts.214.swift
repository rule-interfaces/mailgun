public import Mailgun_Types

extension Mailgun.Path.V5.Accounts {
    public struct SubaccountId: Sendable {
        package let contract: MailgunContracts.API
        package let subaccountId: String
    }
}

extension Mailgun.Path.V5.Accounts {
    public func subaccountId(_ subaccountId: String) -> Mailgun.Path.V5.Accounts.SubaccountId { .init(contract: contract, subaccountId: subaccountId) }
}
