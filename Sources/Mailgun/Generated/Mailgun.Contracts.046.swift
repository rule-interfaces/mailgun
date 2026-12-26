import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Ips.Details {
    public struct All: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Ips.Details {
    public var all: Mailgun.Path.V3.Ips.Details.All { .init(contract: contract) }
}

extension Mailgun.Path.V3.Ips.Details.All {
    public func list(
        limit: Int64? = nil,
        skip: Int64? = nil,
        poolId: String? = nil,
        domainId: String? = nil,
        subaccountId: String? = nil,
        ip: String? = nil,
        sortBy: String? = nil,
        sortOrder: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunTowerApiAccountListIpsDetailedIPsResponseDoc {
        try await self.contract.v3.ips.details.all.list(
            MailgunContracts1.V3.Ips.Details.All.Request.ListQuery(
                limit: limit,
                skip: skip,
                poolId: poolId,
                domainId: domainId,
                subaccountId: subaccountId,
                ip: ip,
                sortBy: sortBy,
                sortOrder: sortOrder
            )
        )
    }
}
