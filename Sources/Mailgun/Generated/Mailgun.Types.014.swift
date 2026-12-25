public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelTypesTagLimitItem: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var count: Int64
        public var id: String?

        public init(limit: Int64, count: Int64, id: String? = nil) {
            self.limit = limit
            self.count = count
            self.id = id
        }
    }
}
