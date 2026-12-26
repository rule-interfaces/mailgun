import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ItemStep.Tag.Stats {
    public struct Aggregates: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.ItemStep.Tag.Stats {
    public var aggregates: Mailgun.Path.V3.ItemStep.Tag.Stats.Aggregates { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.ItemStep.Tag.Stats.Aggregates {
    public func get(tag: String, type: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiTagAggregateResponse {
        try await self.contract.v3.tag.stats.aggregates.get(domain: self.domain, MailgunContracts1.V3.Tag.Stats.Aggregates.Request.GetQuery(tag: tag, type: type))
    }
}
