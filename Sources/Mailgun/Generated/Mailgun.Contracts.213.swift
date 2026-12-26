import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Accounts.Limit.Custom {
    public struct Enable: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Accounts.Limit.Custom {
    public var enable: Mailgun.Path.V5.Accounts.Limit.Custom.Enable { .init(contract: contract) }
}

extension Mailgun.Path.V5.Accounts.Limit.Custom.Enable {
    public func replace() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunAccountsApiGenericSuccess { try await self.contract.v5.accounts.limit.custom.enable.replace() }
}
