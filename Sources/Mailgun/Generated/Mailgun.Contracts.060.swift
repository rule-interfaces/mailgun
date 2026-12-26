import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.IpPools.Item {
    public struct Ip: Sendable {
        package let contract: MailgunContracts.API
        package let poolId: String
        package let ip: String
    }
}

extension Mailgun.Path.V3.IpPools.Item {
    public func ip(_ ip: String) -> Mailgun.Path.V3.IpPools.Item.Ip { .init(contract: contract, poolId: poolId, ip: ip) }
}

extension Mailgun.Path.V3.IpPools.Item.Ip {
    public func replace() async throws(Mailgun.Failure) -> String { try await self.contract.v3.ipPools.ips.replace(poolId: self.poolId, ip: self.ip) }

    public func delete() async throws(Mailgun.Failure) -> String { try await self.contract.v3.ipPools.ips.delete(poolId: self.poolId, ip: self.ip) }
}
