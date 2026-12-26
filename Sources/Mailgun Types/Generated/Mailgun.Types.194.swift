public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsLinkValidationFailed: Hashable, Sendable, JSON.Coded {
        public var total: Int32

        public init(total: Int32) {
            self.total = total
        }
    }
}
