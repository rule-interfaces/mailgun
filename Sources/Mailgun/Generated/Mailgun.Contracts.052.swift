import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.DynamicPools {
    public struct All: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.DynamicPools {
    public var all: Mailgun.Path.V3.DynamicPools.All { .init(contract: contract) }
}

extension Mailgun.Path.V3.DynamicPools.All {
    public func create(goodReputation: String, poorReputation: String, newSenders: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.dynamicPools.all.create(MailgunContracts1.V3.DynamicPools.All.Request.Create(goodReputation: goodReputation, poorReputation: poorReputation, newSenders: newSenders))
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.Acknowledgement { try await self.contract.v3.dynamicPools.all.delete() }
}
