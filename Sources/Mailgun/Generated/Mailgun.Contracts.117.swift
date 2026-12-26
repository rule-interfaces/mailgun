import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ItemStep.Tag {
    public struct Stats: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.ItemStep.Tag {
    public var stats: Mailgun.Path.V3.ItemStep.Tag.Stats { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.ItemStep.Tag.Stats {
    public func get(
        event: String,
        tag: String,
        start: String? = nil,
        end: String? = nil,
        resolution: String? = nil,
        duration: String? = nil,
        provider: String? = nil,
        device: String? = nil,
        country: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatsResponse {
        try await self.contract.v3.tag.stats.get(
            domain: self.domain,
            MailgunContracts1.V3.Tag.Stats.Request.GetQuery(
                event: event,
                tag: tag,
                start: start,
                end: end,
                resolution: resolution,
                duration: duration,
                provider: provider,
                device: device,
                country: country
            )
        )
    }
}
