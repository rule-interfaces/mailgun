public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunThresholdsApiThresholdLimitListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunThresholdsApiThresholdLimitItem]
        public var total: Int64

        public init(items: [Mailgun.GithubComMailgunThresholdsApiThresholdLimitItem], total: Int64) {
            self.items = items
            self.total = total
        }
    }
}
