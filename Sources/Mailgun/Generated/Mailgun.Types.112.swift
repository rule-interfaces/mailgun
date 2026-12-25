public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAccountsApiCustomMessageLimitResponse: Hashable, Sendable, JSON.Coded {
        public var limit: Double?
        public var current: Double?
        public var period: String?

        public init(limit: Double? = nil, current: Double? = nil, period: String? = nil) {
            self.limit = limit
            self.current = current
            self.period = period
        }
    }
}
