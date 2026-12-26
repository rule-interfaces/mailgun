public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsApiThresholdLimitItem: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var metric: String
        public var comparator: String
        public var limit: String
        public var dimension: String
        public var lastChecked: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentCount: String?
        public var description: String?
        public var id: String?
        public var subaccountId: String?
        public var parentAccountId: String?
        public var period: String?
        public var accountGroup: String?
        public var filters: [Mailgun.GithubComMailgunThresholdsApiFilter]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            metric: String,
            comparator: String,
            limit: String,
            dimension: String,
            lastChecked: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentCount: String? = nil,
            description: String? = nil,
            id: String? = nil,
            subaccountId: String? = nil,
            parentAccountId: String? = nil,
            period: String? = nil,
            accountGroup: String? = nil,
            filters: [Mailgun.GithubComMailgunThresholdsApiFilter]? = nil
        ) {
            self.createdAt = createdAt
            self.name = name
            self.metric = metric
            self.comparator = comparator
            self.limit = limit
            self.dimension = dimension
            self.lastChecked = lastChecked
            self.updatedAt = updatedAt
            self.currentCount = currentCount
            self.description = description
            self.id = id
            self.subaccountId = subaccountId
            self.parentAccountId = parentAccountId
            self.period = period
            self.accountGroup = accountGroup
            self.filters = filters
        }
    }
}
