import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public struct DynamicPools: Sendable {
        package let contract: MailgunContracts.API
        package let name: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep2 {
    public var dynamicPools: Mailgun.Path.V3.Domains.ItemStep2.DynamicPools { .init(contract: contract, name: name) }
}

extension Mailgun.Path.V3.Domains.ItemStep2.DynamicPools {
    public func create(replacementIp: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.domains.dynamicPools.create(name: self.name, MailgunContracts1.V3.Domains.DynamicPools.Request.CreateQuery(replacementIp: replacementIp))
    }

    public func delete(replacementIp: String, replacementPoolId: String) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.domains.dynamicPools.delete(
            name: self.name,
            MailgunContracts1.V3.Domains.DynamicPools.Request.DeleteQuery(replacementIp: replacementIp, replacementPoolId: replacementPoolId)
        )
    }
}
