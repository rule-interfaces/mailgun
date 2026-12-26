import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Stats {
    public struct Total: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Stats {
    public var total: Mailgun.Path.V3.Stats.Total { .init(contract: contract) }
}

extension Mailgun.Path.V3.Stats.Total {
    public func get(
        event: String,
        start: String? = nil,
        end: String? = nil,
        resolution: String? = nil,
        duration: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse {
        try await self.contract.v3.stats.total.get(MailgunContracts1.V3.Stats.Total.Request.GetQuery(event: event, start: start, end: end, resolution: resolution, duration: duration))
    }
}
