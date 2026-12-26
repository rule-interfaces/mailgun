public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelLogsResponse: Hashable, Sendable, JSON.Coded {
        public var start: String
        public var end: String
        public var items: [Mailgun.GithubComMailgunLogsApiPkgApiModelLogEvent]
        public var pagination: Mailgun.GithubComMailgunLogsApiPkgApiModelPagingResponse
        public var aggregates: Mailgun.GithubComMailgunLogsApiPkgApiModelAggregates?

        public init(
            start: String,
            end: String,
            items: [Mailgun.GithubComMailgunLogsApiPkgApiModelLogEvent],
            pagination: Mailgun.GithubComMailgunLogsApiPkgApiModelPagingResponse,
            aggregates: Mailgun.GithubComMailgunLogsApiPkgApiModelAggregates? = nil
        ) {
            self.start = start
            self.end = end
            self.items = items
            self.pagination = pagination
            self.aggregates = aggregates
        }
    }
}
