public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutApiTagAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var tag: String?
        public var provider: [String: [String: Int32]]?
        public var country: [String: [String: Int32]]?
        public var device: [String: [String: Int32]]?

        public init(tag: String? = nil, provider: [String: [String: Int32]]? = nil, country: [String: [String: Int32]]? = nil, device: [String: [String: Int32]]? = nil) {
            self.tag = tag
            self.provider = provider
            self.country = country
            self.device = device
        }
    }
}
