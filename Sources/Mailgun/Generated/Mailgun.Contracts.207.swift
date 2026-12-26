import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts {
    public struct HttpSigningKey: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Accounts {
    public var httpSigningKey: Mailgun.Path.V5.Accounts.HttpSigningKey { .init(contract: contract) }
}

extension Mailgun.Path.V5.Accounts.HttpSigningKey {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiHTTPSigningKey { try await self.contract.v5.accounts.httpSigningKey.get() }

    public func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiHTTPSigningKey { try await self.contract.v5.accounts.httpSigningKey.create() }
}
