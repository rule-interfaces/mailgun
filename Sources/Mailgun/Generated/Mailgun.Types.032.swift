public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutApiProvidersAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var providers: [String: [String: Int64]]?

        public init(providers: [String: [String: Int64]]? = nil) {
            self.providers = providers
        }
    }
}
