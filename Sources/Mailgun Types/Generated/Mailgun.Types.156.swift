public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAnalyticsInternalApiRegularItem: Hashable, Sendable, JSON.Coded {
        public var dimensions: [Mailgun.GithubComMailgunAnalyticsClientGolangDimension]?
        public var metrics: Mailgun.GithubComMailgunAnalyticsInternalApiRegularMetrics?

        public init(dimensions: [Mailgun.GithubComMailgunAnalyticsClientGolangDimension]? = nil, metrics: Mailgun.GithubComMailgunAnalyticsInternalApiRegularMetrics? = nil) {
            self.dimensions = dimensions
            self.metrics = metrics
        }
    }
}
