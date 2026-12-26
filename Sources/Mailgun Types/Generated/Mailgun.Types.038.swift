public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bounce: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var code: String?
        public var error: String?
        public var createdAt: String?

        public init(address: String, code: String? = nil, error: String? = nil, createdAt: String? = nil) {
            self.address = address
            self.code = code
            self.error = error
            self.createdAt = createdAt
        }
    }
}
