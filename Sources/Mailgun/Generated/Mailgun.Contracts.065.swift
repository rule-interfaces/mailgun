import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Stats.Total {
    public struct Domains: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Stats.Total {
    public var domains: Mailgun.Path.V3.Stats.Total.Domains { .init(contract: contract) }
}

extension Mailgun.Path.V3.Stats.Total.Domains {
    public func get(event: String, timestamp: String, limit: String? = nil, resolution: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse {
        try await self.contract.v3.stats.total.domains.get(MailgunContracts1.V3.Stats.Total.Domains.Request.GetQuery(event: event, timestamp: timestamp, limit: limit, resolution: resolution))
    }
}
