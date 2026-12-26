import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts {
    public struct ResendActivationEmail: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Accounts {
    public var resendActivationEmail: Mailgun.Path.V5.Accounts.ResendActivationEmail { .init(contract: contract) }
}

extension Mailgun.Path.V5.Accounts.ResendActivationEmail {
    public func create() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess { try await self.contract.v5.accounts.resendActivationEmail.create() }
}
