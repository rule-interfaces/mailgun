public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Complaint: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var createdAt: String?

        public init(address: String, createdAt: String? = nil) {
            self.address = address
            self.createdAt = createdAt
        }
    }
}
