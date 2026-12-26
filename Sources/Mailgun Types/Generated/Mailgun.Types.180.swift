public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsDelivered: Hashable, Sendable, JSON.Coded {
        public var smtp: Int32
        public var http: Int32
        public var optimized: Int32
        public var total: Int32

        public init(smtp: Int32, http: Int32, optimized: Int32, total: Int32) {
            self.smtp = smtp
            self.http = http
            self.optimized = optimized
            self.total = total
        }
    }
}
