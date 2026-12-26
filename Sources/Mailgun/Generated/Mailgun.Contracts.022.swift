import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep.Tag {
    public struct Countries: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep.Tag {
    public var countries: Mailgun.Path.V3.Domains.ItemStep.Tag.Countries { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.Domains.ItemStep.Tag.Countries {
    public func get() async throws(Mailgun.Failure) { try await self.contract.v3.domains.tag.countries.get(domain: self.domain) }
}
