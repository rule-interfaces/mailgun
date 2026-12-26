public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunValidationsValidationV3ParseResponse: Hashable, Sendable, JSON.Coded {
        public var parsed: [String]
        public var unparseable: [String]

        public init(parsed: [String], unparseable: [String]) {
            self.parsed = parsed
            self.unparseable = unparseable
        }
    }
}
