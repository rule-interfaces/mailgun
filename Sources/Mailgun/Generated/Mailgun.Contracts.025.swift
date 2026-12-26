import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains {
    public struct ItemStep2: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains {
    public func callAsFunction(_ name: String) -> Mailgun.Path.V3.Domains.ItemStep2 { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.domains.delete(name: self.name) }
}
