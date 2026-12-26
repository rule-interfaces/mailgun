import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2.Ips {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
        package let ip: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Ips {
    public func callAsFunction(_ ip: String) -> Mailgun.Path.V3.Domains.ItemStep2.Ips.Item { .init(contract: contract, name: name, ip: ip) }
}

extension Mailgun.Path.V3.Domains.ItemStep2.Ips.Item {
    public func delete(ip: String? = nil, poolId: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.domains.ips.delete(name: self.name, ip: self.ip, MailgunContracts1.V3.Domains.Ips.Request.DeleteQuery(ip: ip, poolId: poolId))
    }
}
