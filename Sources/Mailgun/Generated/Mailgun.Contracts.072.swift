import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3 {
    public struct Forwards: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V3 {
    public var forwards: Mailgun.Path.V3.Forwards { .init(contract: contract) }
}

extension Mailgun.Path.V3.Forwards {
    public func get(page: String, limit: Int64, domainName: String? = nil, search: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiListForwardsRulesResp {
        try await self.contract.v3.forwards.get(MailgunContracts1.V3.Forwards.Request.GetQuery(page: page, limit: limit, domainName: domainName, search: search))
    }

    public func create(match: String, forwardUrl: String, forwardRecipient: String, forwardStore: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule {
        try await self.contract.v3.forwards.create(
            MailgunContracts1.V3.Forwards.Request.CreateQuery(match: match, forwardUrl: forwardUrl, forwardRecipient: forwardRecipient, forwardStore: forwardStore)
        )
    }
}
