public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts {
    public struct Subaccounts: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Accounts {
    public var subaccounts: Mailgun.Path.V5.Accounts.Subaccounts { .init(contract: contract) }
}

extension Mailgun.Path.V5.Accounts.Subaccounts {
    public func get(
        sort: MailgunContracts2.V5.Accounts.Subaccounts.Request.GetQuery.Sort? = nil,
        filter: String? = nil,
        limit: Int64? = nil,
        skip: Int64? = nil,
        enabled: Bool? = nil,
        closed: Bool? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountListResponse {
        try await self.contract.v5.accounts.subaccounts.get(
            MailgunContracts2.V5.Accounts.Subaccounts.Request.GetQuery(sort: sort, filter: filter, limit: limit, skip: skip, enabled: enabled, closed: closed)
        )
    }

    public func create(name: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiSubaccountResponse {
        try await self.contract.v5.accounts.subaccounts.create(MailgunContracts2.V5.Accounts.Subaccounts.Request.CreateQuery(name: name))
    }

    public func delete(xMailgunOnBehalfOf: String) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericMessage {
        try await self.contract.v5.accounts.subaccounts.delete(MailgunContracts2.V5.Accounts.Subaccounts.Request.DeleteHeaders(xMailgunOnBehalfOf: xMailgunOnBehalfOf))
    }
}
