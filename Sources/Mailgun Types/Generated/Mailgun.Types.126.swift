public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsInternalModelCheckersChecker: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comparator: String
        public var metric: String
        public var limit: String
        public var name: String
        public var dimension: String
        public var lastChecked: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var nextCheck: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var watchInterval: String?
        public var accountGroup: String?
        public var subaccountId: String?
        public var parentAccountId: String?
        public var id: String?
        public var description: String?
        public var period: String?
        public var warningPercTwo: String?
        public var warningPercOne: String?
        public var alertChannels: [String]?
        public var filters: [Mailgun.GithubComMailgunThresholdsInternalModelCheckersCheckFilter]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comparator: String,
            metric: String,
            limit: String,
            name: String,
            dimension: String,
            lastChecked: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextCheck: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            watchInterval: String? = nil,
            accountGroup: String? = nil,
            subaccountId: String? = nil,
            parentAccountId: String? = nil,
            id: String? = nil,
            description: String? = nil,
            period: String? = nil,
            warningPercTwo: String? = nil,
            warningPercOne: String? = nil,
            alertChannels: [String]? = nil,
            filters: [Mailgun.GithubComMailgunThresholdsInternalModelCheckersCheckFilter]? = nil
        ) {
            self.createdAt = createdAt
            self.comparator = comparator
            self.metric = metric
            self.limit = limit
            self.name = name
            self.dimension = dimension
            self.lastChecked = lastChecked
            self.nextCheck = nextCheck
            self.updatedAt = updatedAt
            self.watchInterval = watchInterval
            self.accountGroup = accountGroup
            self.subaccountId = subaccountId
            self.parentAccountId = parentAccountId
            self.id = id
            self.description = description
            self.period = period
            self.warningPercTwo = warningPercTwo
            self.warningPercOne = warningPercOne
            self.alertChannels = alertChannels
            self.filters = filters
        }
    }
}
