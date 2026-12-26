import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5.Users {
    public struct Me: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5.Users {
    public var me: Mailgun.Path.V5.Users.Me { .init(contract: contract) }
}

extension Mailgun.Path.V5.Users.Me {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunUsersApiUserResponse { try await self.contract.v5.users.me.get() }
}
