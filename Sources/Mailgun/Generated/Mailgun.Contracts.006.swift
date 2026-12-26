import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.DynamicPools {
    public struct Assignable: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Domains.DynamicPools {
    public var assignable: Mailgun.Path.V3.Domains.DynamicPools.Assignable { .init(contract: contract) }
}

extension Mailgun.Path.V3.Domains.DynamicPools.Assignable {
    public func get(subaccountId: String? = nil, domain: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.domains.dynamicPools.assignable.get(MailgunContracts1.V3.Domains.DynamicPools.Assignable.Request.GetQuery(subaccountId: subaccountId, domain: domain))
    }
}
