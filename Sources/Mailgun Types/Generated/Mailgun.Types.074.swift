public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunValidationsModelsPreview: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var valid: Bool
        public var status: String
        public var quantity: Int32
        public var createdAt: Int64
        public var summary: [String: [String: Double]]?
        public var reason: String?

        public init(id: String, valid: Bool, status: String, quantity: Int32, createdAt: Int64, summary: [String: [String: Double]]? = nil, reason: String? = nil) {
            self.id = id
            self.valid = valid
            self.status = status
            self.quantity = quantity
            self.createdAt = createdAt
            self.summary = summary
            self.reason = reason
        }
    }
}
