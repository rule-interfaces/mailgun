public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBandersnatchApiListHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunBandersnatchModelHistoryRecord]
        public var totalItems: Int64
        public var paging: Mailgun.GithubComMailgunScaffoldHttpapiPagingPagingURLs

        public init(items: [Mailgun.GithubComMailgunBandersnatchModelHistoryRecord], totalItems: Int64, paging: Mailgun.GithubComMailgunScaffoldHttpapiPagingPagingURLs) {
            self.items = items
            self.totalItems = totalItems
            self.paging = paging
        }
    }
}
