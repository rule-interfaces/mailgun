import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.All.DynamicPools {
    public struct Enroll: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Domains.All.DynamicPools {
    public var enroll: Mailgun.Path.V3.Domains.All.DynamicPools.Enroll { .init(contract: contract) }
}

extension Mailgun.Path.V3.Domains.All.DynamicPools.Enroll {
    public func create(includeSubaccounts: Bool) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.domains.all.dynamicPools.enroll.create(MailgunContracts1.V3.Domains.All.DynamicPools.Enroll.Request.CreateQuery(includeSubaccounts: includeSubaccounts))
    }
}
