public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutApiStatTypesResponse: Hashable, Sendable, JSON.Coded {
        public var items: [String]

        public init(items: [String]) {
            self.items = items
        }
    }
}
