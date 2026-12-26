public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAnalyticsInternalApiUsageAggregates: Hashable, Sendable, JSON.Coded {
        public var metrics: Mailgun.GithubComMailgunAnalyticsInternalApiUsageMetrics

        public init(metrics: Mailgun.GithubComMailgunAnalyticsInternalApiUsageMetrics) {
            self.metrics = metrics
        }
    }
}
