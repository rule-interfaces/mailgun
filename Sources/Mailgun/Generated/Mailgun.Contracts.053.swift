import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.DynamicPools {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let poolName: String
        package let ip: String
    }
}

extension Mailgun.Path.V3.DynamicPools {
    public func callAsFunction(_ poolName: String, _ ip: String) -> Mailgun.Path.V3.DynamicPools.Item { .init(contract: contract, poolName: poolName, ip: ip) }
}

extension Mailgun.Path.V3.DynamicPools.Item {
    public func update() async throws(Mailgun.Failure) -> String { try await self.contract.v3.dynamicPools.update(poolName: self.poolName, ip: self.ip) }
}
