public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunLogsApiPkgApiModelAggregates: Hashable, Sendable, JSON.Coded {
        public var all: Int64?
        public var metrics: [String: Int64]?

        public init(all: Int64? = nil, metrics: [String: Int64]? = nil) {
            self.all = all
            self.metrics = metrics
        }
    }
}
