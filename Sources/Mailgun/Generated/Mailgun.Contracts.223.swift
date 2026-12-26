import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Sandbox {
    public struct Email: Sendable {
        package let contract: MailgunContracts.API
        package let email: String
    }
}

extension Mailgun.Path.V5.Sandbox {
    public func email(_ email: String) -> Mailgun.Path.V5.Sandbox.Email { .init(contract: contract, email: email) }
}

extension Mailgun.Path.V5.Sandbox.Email {
    public func delete() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericMessage { try await self.contract.v5.sandbox.authRecipients.delete(email: self.email) }
}
