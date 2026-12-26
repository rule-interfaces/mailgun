import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep.Tag {
    public struct Providers: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep.Tag {
    public var providers: Mailgun.Path.V3.Domains.ItemStep.Tag.Providers { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.Domains.ItemStep.Tag.Providers {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiStatTypesResponse { try await self.contract.v3.domains.tag.providers.get(domain: self.domain) }
}
