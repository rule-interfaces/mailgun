import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Stats {
    public struct Filter: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3.Stats {
    public var filter: Mailgun.Path.V3.Stats.Filter { .init(contract: contract) }
}

extension Mailgun.Path.V3.Stats.Filter {
    public func get(
        event: String,
        start: String? = nil,
        end: String? = nil,
        resolution: String? = nil,
        duration: String? = nil,
        filter: String? = nil,
        group: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse {
        try await self.contract.v3.stats.filter.get(
            MailgunContracts1.V3.Stats.Filter.Request.GetQuery(event: event, start: start, end: end, resolution: resolution, duration: duration, filter: filter, group: group)
        )
    }
}
