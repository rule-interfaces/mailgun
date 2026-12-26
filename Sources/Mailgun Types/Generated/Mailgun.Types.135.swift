public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiAccountListIpsAccountIPDoc: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var parentAccountId: String
        public var accountId: String
        public var poolIds: [String]
        public var dedicated: Bool
        public var poolLastModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domainsLastModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            address: String,
            parentAccountId: String,
            accountId: String,
            poolIds: [String],
            dedicated: Bool,
            poolLastModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domainsLastModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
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
