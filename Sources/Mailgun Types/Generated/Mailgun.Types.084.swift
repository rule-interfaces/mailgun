public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBandersnatchModelHistoryRecord: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var owningAccountId: String
        public var accountId: String
        public var accountName: String
        public var domainId: String
        public var domainName: String
        public var newBand: String
        public var prevBand: String
        public var reason: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var bounceRate: Double?
        public var complaintRate: Double?
        public var processedCount: Int64?
        public var initiatedBy: String?

        public init(
            id: String,
            owningAccountId: String,
            accountId: String,
            accountName: String,
            domainId: String,
            domainName: String,
            newBand: String,
            prevBand: String,
            reason: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            bounceRate: Double? = nil,
            complaintRate: Double? = nil,
            processedCount: Int64? = nil,
            initiatedBy: String? = nil
        ) {
            self.id = id
            self.owningAccountId = owningAccountId
            self.accountId = accountId
            self.accountName = accountName
            self.domainId = domainId
            self.domainName = domainName
            self.newBand = newBand
            self.prevBand = prevBand
            self.reason = reason
            self.timestamp = timestamp
            self.bounceRate = bounceRate
            self.complaintRate = complaintRate
            self.processedCount = processedCount
            self.initiatedBy = initiatedBy
        }
    }
}
