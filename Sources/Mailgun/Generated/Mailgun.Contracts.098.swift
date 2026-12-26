import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Item.Bounces {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let domainName: String
        package let address: String
    }
}

extension Mailgun.Path.V3.Item.Bounces {
    public func callAsFunction(_ address: String) -> Mailgun.Path.V3.Item.Bounces.Item { .init(contract: contract, domainName: domainName, address: address) }
}

extension Mailgun.Path.V3.Item.Bounces.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.Bounce { try await self.contract.v3.bounces.get(domainName: self.domainName, address: self.address) }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Removal { try await self.contract.v3.bounces.delete(domainName: self.domainName, address: self.address) }
}
