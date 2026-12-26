import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5 {
    public struct Accounts: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5 {
    public var accounts: Mailgun.Path.V5.Accounts { .init(contract: contract) }
}

extension Mailgun.Path.V5.Accounts {
    public func replace(
        name: String? = nil,
        inactiveSessionTimeout: Int64? = nil,
        absoluteSessionTimeout: Int64? = nil,
        logoutRedirectUrl: String? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericMessage {
        try await self.contract.v5.accounts.replace(
            MailgunContracts2.V5.Accounts.Request.ReplaceQuery(
                name: name,
                inactiveSessionTimeout: inactiveSessionTimeout,
                absoluteSessionTimeout: absoluteSessionTimeout,
                logoutRedirectUrl: logoutRedirectUrl
            )
        )
    }
}
