import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5 {
    public struct User: Sendable {
        package let contract: MailgunContracts.API
        package let userId: String
    }
}

extension Mailgun.Path.V5 {
    public func user(_ userId: String) -> Mailgun.Path.V5.User { .init(contract: contract, userId: userId) }
}

extension Mailgun.Path.V5.User {
    public func get() async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunUsersApiUserResponse { try await self.contract.v5.users.get(userId: self.userId) }
}
