public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsInternalModelLimittrackerTracker: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var metric: String
        public var limit: String
        public var id: String?
        public var updatedAt: String?
        public var subaccountId: String?
        public var parentAccountId: String?

        public init(createdAt: String, metric: String, limit: String, id: String? = nil, updatedAt: String? = nil, subaccountId: String? = nil, parentAccountId: String? = nil) {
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
