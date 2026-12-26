import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2.Pool {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
        package let ip: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Pool {
    public func callAsFunction(_ ip: String) -> Mailgun.Path.V3.Domains.ItemStep2.Pool.Item { .init(contract: contract, name: name, ip: ip) }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Pool.Item {
    public func delete(ip: String? = nil, poolId: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.domains.pool.delete(name: self.name, ip: self.ip, MailgunContracts1.V3.Domains.Pool.Request.DeleteQuery(ip: ip, poolId: poolId))
    }
}
