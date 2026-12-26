public import JSON
import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct DynamicPools: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3 {
    public var dynamicPools: Mailgun.Path.V3.DynamicPools { .init(contract: contract) }
}

extension Mailgun.Path.V3.DynamicPools {
    public func get() async throws(Mailgun.Failure) -> [String: JSON] { try await self.contract.v3.dynamicPools.get() }
}
