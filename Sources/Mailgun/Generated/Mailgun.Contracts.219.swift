import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts.Subaccount.Limit.Custom {
    public struct Monthly: Sendable {
        package let contract: MailgunContracts.API
        package let subaccountId: String
    }
}

extension Mailgun.Path.V5.Accounts.Subaccount.Limit.Custom {
    public var monthly: Mailgun.Path.V5.Accounts.Subaccount.Limit.Custom.Monthly { .init(contract: contract, subaccountId: subaccountId) }
}

extension Mailgun.Path.V5.Accounts.Subaccount.Limit.Custom.Monthly {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiCustomMessageLimitResponse {
        try await self.contract.v5.accounts.subaccounts.limit.custom.monthly.get(subaccountId: self.subaccountId)
    }

    public func replace(limit: Double) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess {
        try await self.contract.v5.accounts.subaccounts.limit.custom.monthly.replace(
            subaccountId: self.subaccountId,
            MailgunContracts2.V5.Accounts.Subaccounts.Limit.Custom.Monthly.Request.ReplaceQuery(limit: limit)
        )
    }

    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess {
        try await self.contract.v5.accounts.subaccounts.limit.custom.monthly.delete(subaccountId: self.subaccountId)
    }
}
