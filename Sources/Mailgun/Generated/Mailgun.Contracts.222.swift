public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Sandbox {
    public struct AuthRecipients: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Sandbox {
    public var authRecipients: Mailgun.Path.V5.Sandbox.AuthRecipients { .init(contract: contract) }
}

extension Mailgun.Path.V5.Sandbox.AuthRecipients {
    public func get() async throws(Mailgun.Failure) -> MailgunContracts2.V5.Sandbox.AuthRecipients.Reply.Get { try await self.contract.v5.sandbox.authRecipients.get() }

    public func create(email: String) async throws(Mailgun.Failure) -> MailgunContracts2.V5.Sandbox.AuthRecipients.Reply.Create {
        try await self.contract.v5.sandbox.authRecipients.create(MailgunContracts2.V5.Sandbox.AuthRecipients.Request.CreateQuery(email: email))
    }
}
