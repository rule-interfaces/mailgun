public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Engagement: Hashable, Sendable, JSON.Coded {
        public var engaging: Bool
        public var isBot: Bool
        public var behavior: String?

        public init(engaging: Bool, isBot: Bool, behavior: String? = nil) {
            self.engaging = engaging
            self.isBot = isBot
            self.behavior = behavior
        }
    }
}
