public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunUsersApiUserListResponse: Hashable, Sendable, JSON.Coded {
        public var users: [Mailgun.GithubComMailgunUsersApiUserResponse]?
        public var total: Int64?

        public init(users: [Mailgun.GithubComMailgunUsersApiUserResponse]? = nil, total: Int64? = nil) {
            self.users = users
            self.total = total
        }
    }
}
