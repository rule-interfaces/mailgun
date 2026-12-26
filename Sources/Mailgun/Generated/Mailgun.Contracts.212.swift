import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts.Limit.Custom {
    public struct Monthly: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Accounts.Limit.Custom {
    public var monthly: Mailgun.Path.V5.Accounts.Limit.Custom.Monthly { .init(contract: contract) }
}

extension Mailgun.Path.V5.Accounts.Limit.Custom.Monthly {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiCustomMessageLimitResponse { try await self.contract.v5.accounts.limit.custom.monthly.get() }

    public func replace(limit: Double) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess {
        try await self.contract.v5.accounts.limit.custom.monthly.replace(MailgunContracts2.V5.Accounts.Limit.Custom.Monthly.Request.ReplaceQuery(limit: limit))
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess { try await self.contract.v5.accounts.limit.custom.monthly.delete() }
}
