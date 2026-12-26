import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.DynamicPools {
    public struct ItemStep: Sendable {
        package let contract: MailgunContracts.API
        package let poolName: String
    }
}

extension Mailgun.Path.V3.DynamicPools {
    public func callAsFunction(_ poolName: String) -> Mailgun.Path.V3.DynamicPools.ItemStep { .init(contract: contract, poolName: poolName) }
}

extension Mailgun.Path.V3.DynamicPools.ItemStep {
    public func update(addIp: String, removeIp: String) async throws(Mailgun.Failure) -> String {
        try await self.contract.v3.dynamicPools.update(poolName: self.poolName, MailgunContracts1.V3.DynamicPools.Request.UpdatePoolNameRequest(addIp: addIp, removeIp: removeIp))
    }
}
