import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts {
    public struct Subaccount: Sendable {
        package let contract: MailgunContracts.API
        package let subaccountId: String
    }
}

extension Mailgun.Path.V5.Accounts {
    public func subaccount(_ subaccountId: String) -> Mailgun.Path.V5.Accounts.Subaccount { .init(contract: contract, subaccountId: subaccountId) }
}

extension Mailgun.Path.V5.Accounts.Subaccount {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse { try await self.contract.v5.accounts.subaccounts.get(subaccountId: self.subaccountId) }

    public func disable(reason: String? = nil, note: String? = nil) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse {
        try await self.contract.v5.accounts.subaccounts.disable(subaccountId: self.subaccountId, MailgunContracts2.V5.Accounts.Subaccounts.Request.DisableQuery(reason: reason, note: note))
    }

    public func enable() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse {
        try await self.contract.v5.accounts.subaccounts.enable(subaccountId: self.subaccountId)
    }
}
