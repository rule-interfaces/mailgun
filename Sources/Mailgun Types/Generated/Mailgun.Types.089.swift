public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAnalyticsInternalApiUsageMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunAnalyticsInternalApiUsageItem]
        public var start: String?
        public var end: String?
        public var resolution: String?
        public var duration: String?
        public var dimensions: [String]?
        public var pagination: Mailgun.GithubComMailgunAnalyticsClientGolangPagination?
        public var aggregates: Mailgun.GithubComMailgunAnalyticsInternalApiUsageAggregates?

        public init(
            items: [Mailgun.GithubComMailgunAnalyticsInternalApiUsageItem],
            start: String? = nil,
            end: String? = nil,
            resolution: String? = nil,
            duration: String? = nil,
            dimensions: [String]? = nil,
            pagination: Mailgun.GithubComMailgunAnalyticsClientGolangPagination? = nil,
            aggregates: Mailgun.GithubComMailgunAnalyticsInternalApiUsageAggregates? = nil
        ) {
            self.items = items
            self.start = start
            self.end = end
            self.resolution = resolution
            self.duration = duration
            self.dimensions = dimensions
            self.pagination = pagination
            self.aggregates = aggregates
        }
    }
}
