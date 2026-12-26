import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.IpPools.Item {
    public struct Domains: Sendable {
        package let contract: MailgunContracts.API
        package let poolId: String
    }
}

extension Mailgun.Path.V3.IpPools.Item {
    public var domains: Mailgun.Path.V3.IpPools.Item.Domains { .init(contract: contract, poolId: poolId) }
}

extension Mailgun.Path.V3.IpPools.Item.Domains {
    public func get(limit: Int64? = nil, page: String? = nil, search: String? = nil, sortBy: String? = nil, sortOrder: String? = nil) async throws(Mailgun.Failure) -> String {
        try await self.contract.v3.ipPools.domains.get(
            poolId: self.poolId,
            MailgunContracts1.V3.IpPools.Domains.Request.GetQuery(limit: limit, page: page, search: search, sortBy: sortBy, sortOrder: sortOrder)
        )
    }
}
