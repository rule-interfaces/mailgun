public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAnalyticsInternalApiRegularMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunAnalyticsInternalApiRegularItem]
        public var start: String?
        public var end: String?
        public var resolution: String?
        public var duration: String?
        public var dimensions: [String]?
        public var pagination: Mailgun.GithubComMailgunAnalyticsClientGolangPagination?
        public var aggregates: Mailgun.GithubComMailgunAnalyticsInternalApiRegularAggregates?

        public init(
            items: [Mailgun.GithubComMailgunAnalyticsInternalApiRegularItem],
            start: String? = nil,
            end: String? = nil,
            resolution: String? = nil,
            duration: String? = nil,
            dimensions: [String]? = nil,
            pagination: Mailgun.GithubComMailgunAnalyticsClientGolangPagination? = nil,
            aggregates: Mailgun.GithubComMailgunAnalyticsInternalApiRegularAggregates? = nil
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
