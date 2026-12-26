import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts.Subaccounts.IpPools {
    public struct All: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Accounts.Subaccounts.IpPools {
    public var all: Mailgun.Path.V5.Accounts.Subaccounts.IpPools.All { .init(contract: contract) }
}

extension Mailgun.Path.V5.Accounts.Subaccounts.IpPools.All {
    public func list() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiSubaccountsListSubaccountDIPPsResponse { try await self.contract.v5.accounts.subaccounts.ipPools.all.list() }
}
