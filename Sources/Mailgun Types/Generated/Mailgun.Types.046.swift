public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RouteResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var priority: Int64?
        public var description: String?
        public var expression: String?
        public var actions: [String]?
        public var createdAt: String?

        public init(id: String? = nil, priority: Int64? = nil, description: String? = nil, expression: String? = nil, actions: [String]? = nil, createdAt: String? = nil) {
            self.id = id
            self.priority = priority
            self.description = description
            self.expression = expression
            self.actions = actions
            self.createdAt = createdAt
        }
    }
}
