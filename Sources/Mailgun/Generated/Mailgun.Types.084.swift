public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunBandersnatchApiDomainListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunBandersnatchModelDomain]
        public var totalItems: Int64
        public var paging: Mailgun.GithubComMailgunScaffoldHttpapiPagingPagingURLs

        public init(items: [Mailgun.GithubComMailgunBandersnatchModelDomain], totalItems: Int64, paging: Mailgun.GithubComMailgunScaffoldHttpapiPagingPagingURLs) {
            self.items = items
            self.totalItems = totalItems
            self.paging = paging
        }
    }
}
