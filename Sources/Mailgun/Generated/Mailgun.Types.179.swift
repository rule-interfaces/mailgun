public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsDelivered: Hashable, Sendable, JSON.Coded {
        public var smtp: Int64
        public var http: Int64
        public var optimized: Int64
        public var total: Int64

        public init(smtp: Int64, http: Int64, optimized: Int64, total: Int64) {
            self.smtp = smtp
            self.http = http
            self.optimized = optimized
            self.total = total
        }
    }
}
