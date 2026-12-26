import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts.SubaccountId {
    public struct IpPool: Sendable {
        package let contract: MailgunContracts.API
        package let subaccountId: String
    }
}

extension Mailgun.Path.V5.Accounts.SubaccountId {
    public var ipPool: Mailgun.Path.V5.Accounts.SubaccountId.IpPool { .init(contract: contract, subaccountId: subaccountId) }
}

extension Mailgun.Path.V5.Accounts.SubaccountId.IpPool {
    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse {
        try await self.contract.v5.accounts.subaccounts.ipPool.replace(subaccountId: self.subaccountId)
    }

    public func delete(poolId: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiStartSagaResponse {
        try await self.contract.v5.accounts.subaccounts.ipPool.delete(subaccountId: self.subaccountId, MailgunContracts2.V5.Accounts.Subaccounts.IpPool.Request.DeleteQuery(poolId: poolId))
    }
}
