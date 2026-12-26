public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V1.DynamicPools {
    public struct Domains: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V1.DynamicPools {
    public var domains: Mailgun.Path.V1.DynamicPools.Domains { .init(contract: contract) }
}

extension Mailgun.Path.V1.DynamicPools.Domains {
    public func get(
        limit: Int64? = nil,
        account: String? = nil,
        pool: String? = nil,
        sortBy: MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery.SortBy? = nil,
        sortOrder: MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery.SortOrder? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunBandersnatchApiDomainListResponse {
        try await self.contract.v1.dynamicPools.domains.get(
            MailgunContracts2.V1.DynamicPools.Domains.Request.GetQuery(limit: limit, account: account, pool: pool, sortBy: sortBy, sortOrder: sortOrder)
        )
    }
}
