public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBandersnatchModelDomain: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var accountId: String
        public var accountName: String
        public var name: String
        public var registeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pool: String
        public var override: Bool
        public var bounceRate: Double?
        public var complaintRate: Double?
        public var processedCount: Int64?

        public init(
            id: String,
            accountId: String,
            accountName: String,
            name: String,
            registeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pool: String,
            override: Bool,
            bounceRate: Double? = nil,
            complaintRate: Double? = nil,
            processedCount: Int64? = nil
        ) {
            self.id = id
            self.accountId = accountId
            self.accountName = accountName
            self.name = name
            self.registeredAt = registeredAt
            self.pool = pool
            self.override = override
            self.bounceRate = bounceRate
            self.complaintRate = complaintRate
            self.processedCount = processedCount
        }
    }
}
