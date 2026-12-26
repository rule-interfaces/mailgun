import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ItemStep.Aggregates {
    public struct Countries: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.ItemStep.Aggregates {
    public var countries: Mailgun.Path.V3.ItemStep.Aggregates.Countries { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.ItemStep.Aggregates.Countries {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiCountriesAggregateResponse { try await self.contract.v3.aggregates.countries.get(domain: self.domain) }
}
