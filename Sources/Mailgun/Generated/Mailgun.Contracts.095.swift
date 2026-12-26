import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item.Unsubscribes {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let address: String
    }
}

extension Mailgun.Path.V3.Item.Unsubscribes {
    public func callAsFunction(_ address: String) -> Mailgun.Path.V3.Item.Unsubscribes.Item { .init(contract: contract, domainName: domainName, address: address) }
}

extension Mailgun.Path.V3.Item.Unsubscribes.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.Unsubscribe { try await self.contract.v3.unsubscribes.get(domainName: self.domainName, address: self.address) }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Removal { try await self.contract.v3.unsubscribes.delete(domainName: self.domainName, address: self.address) }
}
