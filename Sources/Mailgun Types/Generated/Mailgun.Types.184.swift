public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsClicked: Hashable, Sendable, JSON.Coded {
        public var total: Int32
        public var unique: Int32?

        public init(total: Int32, unique: Int32? = nil) {
            self.total = total
            self.unique = unique
        }
    }
}
