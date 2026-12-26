public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unsubscribe: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var tags: [String]?
        public var createdAt: String?

        public init(address: String, tags: [String]? = nil, createdAt: String? = nil) {
            self.address = address
            self.tags = tags
            self.createdAt = createdAt
        }
    }
}
