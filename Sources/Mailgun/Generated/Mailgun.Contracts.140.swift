import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V4.Authority {
    public struct Keys: Sendable {
        package let contract: MailgunContracts.API
        package let authorityName: String
    }
}

extension Mailgun.Path.V4.Authority {
    public var keys: Mailgun.Path.V4.Authority.Keys { .init(contract: contract, authorityName: authorityName) }
}

extension Mailgun.Path.V4.Authority.Keys {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunDomainsHttpapiAuthorityKeysResponse { try await self.contract.v4.domains.keys.get(authorityName: self.authorityName) }
}
