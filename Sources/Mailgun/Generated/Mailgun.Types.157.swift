public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAnalyticsInternalApiUsageItem: Hashable, Sendable, JSON.Coded {
        public var dimensions: [Mailgun.GithubComMailgunAnalyticsClientGolangDimension]?
        public var metrics: Mailgun.GithubComMailgunAnalyticsInternalApiUsageMetrics?

        public init(dimensions: [Mailgun.GithubComMailgunAnalyticsClientGolangDimension]? = nil, metrics: Mailgun.GithubComMailgunAnalyticsInternalApiUsageMetrics? = nil) {
            self.dimensions = dimensions
            self.metrics = metrics
        }
    }
}
