import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun.Validation {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Engagement: JSON.Coded, Hashable, Sendable {
        public var engaging: Bool
        public var behavior: Mailgun.Validation.Engagement.Behavior?
        public var isBot: Bool

        public init(engaging: Bool, behavior: Mailgun.Validation.Engagement.Behavior? = nil, isBot: Bool = false) {
            self.engaging = engaging
            self.behavior = behavior
            self.isBot = isBot
        }
    }
}
