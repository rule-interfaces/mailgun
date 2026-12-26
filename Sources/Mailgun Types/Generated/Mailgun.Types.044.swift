public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBlackbookApiGetWhitelistPaginationResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunBlackbookModelWhitelist]
        public var paging: Mailgun.Paging

        public init(items: [Mailgun.GithubComMailgunBlackbookModelWhitelist], paging: Mailgun.Paging) {
            self.items = items
            self.paging = paging
        }
    }
}
