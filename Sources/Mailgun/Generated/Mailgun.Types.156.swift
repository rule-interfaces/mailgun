public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAnalyticsInternalApiRegularAggregates: Hashable, Sendable, JSON.Coded {
        public var metrics: Mailgun.GithubComMailgunAnalyticsInternalApiRegularMetrics

        public init(metrics: Mailgun.GithubComMailgunAnalyticsInternalApiRegularMetrics) {
            self.metrics = metrics
        }
    }
}
