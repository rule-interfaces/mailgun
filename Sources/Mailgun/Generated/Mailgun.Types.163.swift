public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTagsApiPkgApiModelTag: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var parentAccountId: String
        public var tag: String
        public var description: String
        public var accountName: String
        public var firstSeen: JSON?
        public var lastSeen: JSON?
        public var metrics: Mailgun.GithubComMailgunAnalyticsClientGolangMetrics?

        public init(
            accountId: String,
            parentAccountId: String,
            tag: String,
            description: String,
            accountName: String,
            firstSeen: JSON? = nil,
            lastSeen: JSON? = nil,
            metrics: Mailgun.GithubComMailgunAnalyticsClientGolangMetrics? = nil
        ) {
            self.accountId = accountId
            self.parentAccountId = parentAccountId
            self.tag = tag
            self.description = description
            self.accountName = accountName
            self.firstSeen = firstSeen
            self.lastSeen = lastSeen
            self.metrics = metrics
        }
    }
}
