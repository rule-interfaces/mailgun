public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsAccepted: Hashable, Sendable, JSON.Coded {
        public var incoming: Int32
        public var outgoing: Int32
        public var total: Int32

        public init(incoming: Int32, outgoing: Int32, total: Int32) {
            self.incoming = incoming
            self.outgoing = outgoing
            self.total = total
        }
    }
}
