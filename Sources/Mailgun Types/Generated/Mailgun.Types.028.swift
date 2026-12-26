public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutApiTagListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunScoutModelTagsTagItem]
        public var paging: Mailgun.Paging

        public init(items: [Mailgun.GithubComMailgunScoutModelTagsTagItem], paging: Mailgun.Paging) {
            self.items = items
            self.paging = paging
        }
    }
}
