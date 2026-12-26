public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutApiStatsResponse: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var start: String
        public var end: String
        public var resolution: String
        public var stats: [Mailgun.GithubComMailgunScoutModelStatsStatsItem]
        public var tag: String?
        public var type: Mailgun.GithubComMailgunScoutModelTypesStatType?

        public init(
            description: String,
            start: String,
            end: String,
            resolution: String,
            stats: [Mailgun.GithubComMailgunScoutModelStatsStatsItem],
            tag: String? = nil,
            type: Mailgun.GithubComMailgunScoutModelTypesStatType? = nil
        ) {
            self.description = description
            self.start = start
            self.end = end
            self.resolution = resolution
            self.stats = stats
            self.tag = tag
            self.type = type
        }
    }
}
