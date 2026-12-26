import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ItemStep.Aggregates {
    public struct Providers: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.ItemStep.Aggregates {
    public var providers: Mailgun.Path.V3.ItemStep.Aggregates.Providers { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.ItemStep.Aggregates.Providers {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiProvidersAggregateResponse { try await self.contract.v3.aggregates.providers.get(domain: self.domain) }
}
