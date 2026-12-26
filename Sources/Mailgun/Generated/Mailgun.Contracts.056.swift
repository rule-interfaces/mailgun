import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.IpPools {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let poolId: String
    }
}

extension Mailgun.Path.V3.IpPools {
    public func callAsFunction(_ poolId: String) -> Mailgun.Path.V3.IpPools.Item { .init(contract: contract, poolId: poolId) }
}

extension Mailgun.Path.V3.IpPools.Item {
    public func get() async throws(Mailgun.Failure) -> String { try await self.contract.v3.ipPools.get(poolId: self.poolId) }

    public func update(
        addIp: String? = nil,
        description: String? = nil,
        linkDomain: String? = nil,
        name: String? = nil,
        removeIp: String? = nil,
        unlinkDomain: String? = nil
    ) async throws(Mailgun.Failure) -> String {
        try await self.contract.v3.ipPools.update(
            poolId: self.poolId,
            MailgunContracts1.V3.IpPools.Request.Update(addIp: addIp, description: description, linkDomain: linkDomain, name: name, removeIp: removeIp, unlinkDomain: unlinkDomain)
        )
    }

    public func delete(ip: String, poolId: String) async throws(Mailgun.Failure) -> String {
        try await self.contract.v3.ipPools.delete(poolId: self.poolId, MailgunContracts1.V3.IpPools.Request.DeleteQuery(ip: ip, poolId: poolId))
    }

    public func ipsJson(ips: [String]) async throws(Mailgun.Failure) -> String {
        try await self.contract.v3.ipPools.ipsJson(poolId: self.poolId, MailgunContracts1.V3.IpPools.Request.IpsJson(ips: ips))
    }
}
