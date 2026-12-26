public import JSON
import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.DynamicPools.Domains.Item {
    public struct Override: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V1.DynamicPools.Domains.Item {
    public var override: Mailgun.Path.V1.DynamicPools.Domains.Item.Override { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V1.DynamicPools.Domains.Item.Override {
    public func replace(pool: String) async throws(Mailgun.Failure) -> [String: JSON] {
        try await self.contract.v1.dynamicPools.domains.override.replace(name: self.name, MailgunContracts2.V1.DynamicPools.Domains.Override.Request.Replace(pool: pool))
    }

    public func delete() async throws(Mailgun.Failure) -> [String: JSON] { try await self.contract.v1.dynamicPools.domains.override.delete(name: self.name) }
}
