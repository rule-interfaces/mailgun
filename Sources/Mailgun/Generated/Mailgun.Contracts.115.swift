import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.ItemStep {
    public struct Tags: Sendable {
        package let contract: MailgunContracts.API
        package let domain: String
    }
}

extension Mailgun.Path.V3.ItemStep {
    public var tags: Mailgun.Path.V3.ItemStep.Tags { .init(contract: contract, domain: domain) }
}

extension Mailgun.Path.V3.ItemStep.Tags {
    public func get(page: String? = nil, limit: Int64? = nil, tag: String? = nil, prefix: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunScoutApiTagListResponse {
        try await self.contract.v3.tags.get(domain: self.domain, MailgunContracts1.V3.Tags.Request.GetQuery(page: page, limit: limit, tag: tag, prefix: prefix))
    }
}
