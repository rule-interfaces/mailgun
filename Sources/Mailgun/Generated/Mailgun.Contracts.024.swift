import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Domains.ItemStep.Limits {
    public struct Tag: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.Domains.ItemStep.Limits {
    public var tag: Mailgun.Path.V3.Domains.ItemStep.Limits.Tag { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.Domains.ItemStep.Limits.Tag {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutModelTypesTagLimitItem { try await self.contract.v3.domains.limits.tag.get(domain: self.domain) }
}
