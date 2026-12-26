import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBlackbookModelWhitelist: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: String
        @Named("createdAt")
        public var createdAt: String?
        public var reason: String?

        public init(type: String, value: String, createdAt: String? = nil, reason: String? = nil) {
            self.type = type
            self.value = value
            self.createdAt = createdAt
            self.reason = reason
        }
    }
}
