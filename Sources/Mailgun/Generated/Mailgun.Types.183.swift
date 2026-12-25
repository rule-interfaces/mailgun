public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsClicked: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var unique: Int64?

        public init(total: Int64, unique: Int64? = nil) {
            self.total = total
            self.unique = unique
        }
    }
}
