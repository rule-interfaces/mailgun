public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelTypesStatType: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var key: String

        public init(type: String, key: String) {
            self.type = type
            self.key = key
        }
    }
}
