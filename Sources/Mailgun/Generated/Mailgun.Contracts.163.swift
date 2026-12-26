public import JSON
import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.DynamicPools.Domains.Item {
    public struct Preview: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V1.DynamicPools.Domains.Item {
    public var preview: Mailgun.Path.V1.DynamicPools.Domains.Item.Preview { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V1.DynamicPools.Domains.Item.Preview {
    public func get() async throws(Mailgun.Failure) -> [String: JSON] { try await self.contract.v1.dynamicPools.domains.preview.get(name: self.name) }
}
