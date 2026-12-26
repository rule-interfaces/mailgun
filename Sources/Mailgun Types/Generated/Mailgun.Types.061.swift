public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunPathfinderHttpapiForwardsRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var accountId: String
        public var domainName: String
        public var domainId: String
        public var match: String
        public var forward: Mailgun.GithubComMailgunPathfinderHttpapiForward
        public var createdAt: String
        public var updatedAt: String

        public init(
            id: String,
            accountId: String,
            domainName: String,
            domainId: String,
            match: String,
            forward: Mailgun.GithubComMailgunPathfinderHttpapiForward,
            createdAt: String,
            updatedAt: String
        ) {
            self.id = id
            self.accountId = accountId
            self.domainName = domainName
            self.domainId = domainId
            self.match = match
            self.forward = forward
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
