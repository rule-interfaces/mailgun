import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.IpPools.Item {
    public struct Delegate: Sendable {
        package let contract: MailgunContracts.API
        package let poolId: String
    }
}

extension Mailgun.Path.V3.IpPools.Item {
    public var delegate: Mailgun.Path.V3.IpPools.Item.Delegate { .init(contract: contract, poolId: poolId) }
}

extension Mailgun.Path.V3.IpPools.Item.Delegate {
    public func replace(subaccountId: String) async throws(Mailgun.Failure) -> String {
        try await self.contract.v3.ipPools.delegate.replace(poolId: self.poolId, MailgunContracts1.V3.IpPools.Delegate.Request.Replace(subaccountId: subaccountId))
    }

    public func delete(subaccountId: String) async throws(Mailgun.Failure) -> String {
        try await self.contract.v3.ipPools.delegate.delete(poolId: self.poolId, MailgunContracts1.V3.IpPools.Delegate.Request.Delete(subaccountId: subaccountId))
    }
}
