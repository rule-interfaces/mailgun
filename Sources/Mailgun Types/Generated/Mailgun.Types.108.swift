public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAlertsInternalApiListSlackChannelsResp: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunAlertsInternalApiSlackChannel]
        public var paging: Mailgun.Paging

        public init(items: [Mailgun.GithubComMailgunAlertsInternalApiSlackChannel], paging: Mailgun.Paging) {
            self.items = items
            self.paging = paging
        }
    }
}
