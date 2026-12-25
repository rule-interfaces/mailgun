public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsLinkValidationFailed: Hashable, Sendable, JSON.Coded {
        public var total: Int64

        public init(total: Int64) {
            self.total = total
        }
    }
}
