public import Mailgun_Types

extension Mailgun.Path.V5.Accounts.Subaccounts {
    public struct IpPools: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Accounts.Subaccounts {
    public var ipPools: Mailgun.Path.V5.Accounts.Subaccounts.IpPools { .init(contract: contract) }
}
