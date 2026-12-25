public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiAccountListIpsAccountIPDoc: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var parentAccountId: String
        public var accountId: String
        public var poolIds: [String]
        public var dedicated: Bool
        public var poolLastModifiedAt: String
        public var domainsLastModifiedAt: String
        public var createdAt: String?

        public init(
            address: String,
            parentAccountId: String,
            accountId: String,
            poolIds: [String],
            dedicated: Bool,
            poolLastModifiedAt: String,
            domainsLastModifiedAt: String,
            createdAt: String? = nil
        ) {
            self.address = address
            self.parentAccountId = parentAccountId
            self.accountId = accountId
            self.poolIds = poolIds
            self.dedicated = dedicated
            self.poolLastModifiedAt = poolLastModifiedAt
            self.domainsLastModifiedAt = domainsLastModifiedAt
            self.createdAt = createdAt
        }
    }
}
