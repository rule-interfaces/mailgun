import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ItemStep.Stats {
    public struct Total: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.ItemStep.Stats {
    public var total: Mailgun.Path.V3.ItemStep.Stats.Total { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.ItemStep.Stats.Total {
    public func get(
        event: String,
        start: String? = nil,
        end: String? = nil,
        resolution: String? = nil,
        duration: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse {
        try await self.contract.v3.stats.total.get(
            domain: self.domain,
            MailgunContracts1.V3.Stats.Total.Request.GetDomainQuery(event: event, start: start, end: end, resolution: resolution, duration: duration)
        )
    }
}
