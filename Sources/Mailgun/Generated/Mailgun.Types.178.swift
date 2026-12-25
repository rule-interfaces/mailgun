public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsAccepted: Hashable, Sendable, JSON.Coded {
        public var incoming: Int64
        public var outgoing: Int64
        public var total: Int64

        public init(incoming: Int64, outgoing: Int64, total: Int64) {
            self.incoming = incoming
            self.outgoing = outgoing
            self.total = total
        }
    }
}
