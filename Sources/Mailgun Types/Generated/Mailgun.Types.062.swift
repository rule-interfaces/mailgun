public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunPathfinderHttpapiListForwardsRulesResp: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule]
        public var paging: Mailgun.Paging

        public init(items: [Mailgun.GithubComMailgunPathfinderHttpapiForwardsRule], paging: Mailgun.Paging) {
            self.items = items
            self.paging = paging
        }
    }
}
