import Mailgun_Contracts_1
public import Mailgun_Types

extension Mailgun.Path.V3.Forwards {
    public struct Item: Sendable {
        package let contract: MailgunContracts.API
        package let id: String
    }
}

extension Mailgun.Path.V3.Forwards {
    public func callAsFunction(_ id: String) -> Mailgun.Path.V3.Forwards.Item { .init(contract: contract, id: id) }
}

extension Mailgun.Path.V3.Forwards.Item {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule { try await self.contract.v3.forwards.get(id: self.id) }

    public func replace(
        match: String? = nil,
        forwardUrl: String? = nil,
        forwardRecipient: String? = nil,
        forwardStore: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule {
        try await self.contract.v3.forwards.replace(
            id: self.id,
            MailgunContracts1.V3.Forwards.Request.ReplaceQuery(match: match, forwardUrl: forwardUrl, forwardRecipient: forwardRecipient, forwardStore: forwardStore)
        )
    }

    public func delete(domainName: String? = nil) async throws(Mailgun.Failure) -> Mailgun.Acknowledgement {
        try await self.contract.v3.forwards.delete(id: self.id, MailgunContracts1.V3.Forwards.Request.DeleteQuery(domainName: domainName))
    }
}
