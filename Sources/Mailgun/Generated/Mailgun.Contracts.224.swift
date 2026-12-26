public import Mailgun_Contracts_2
public import Mailgun_Types

extension Mailgun.Path.V5 {
    public struct Users: Sendable {
        package let contract: MailgunContracts.API
    }
}

extension Mailgun.Path.V5 {
    public var users: Mailgun.Path.V5.Users { .init(contract: contract) }
}

extension Mailgun.Path.V5.Users {
    public func get(
        role: MailgunContracts2.V5.Users.Request.GetQuery.Role? = nil,
        limit: Int64? = nil,
        skip: Int64? = nil
    ) async throws(Mailgun.Failure) -> Mailgun.GithubComMailgunUsersApiUserListResponse {
        try await self.contract.v5.users.get(MailgunContracts2.V5.Users.Request.GetQuery(role: role, limit: limit, skip: skip))
    }
}
