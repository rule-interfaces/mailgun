public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelTypesTagLimitItem: Hashable, Sendable, JSON.Coded {
        public var limit: Int32
        public var count: Int32
        public var id: String?

        public init(limit: Int32, count: Int32, id: String? = nil) {
            self.limit = limit
            self.count = count
            self.id = id
        }
    }
}
