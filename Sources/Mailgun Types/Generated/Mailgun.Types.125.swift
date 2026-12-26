public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsInternalModelLimittrackerTracker: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metric: String
        public var limit: String
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subaccountId: String?
        public var parentAccountId: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metric: String,
            limit: String,
            id: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subaccountId: String? = nil,
            parentAccountId: String? = nil
        ) {
            self.createdAt = createdAt
            self.metric = metric
            self.limit = limit
            self.id = id
            self.updatedAt = updatedAt
            self.subaccountId = subaccountId
            self.parentAccountId = parentAccountId
        }
    }
}
