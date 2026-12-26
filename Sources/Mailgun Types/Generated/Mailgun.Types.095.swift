public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTagsApiPkgApiModelTagsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunTagsApiPkgApiModelTag]
        public var pagination: Mailgun.GithubComMailgunTagsApiPkgApiModelPagination?

        public init(items: [Mailgun.GithubComMailgunTagsApiPkgApiModelTag], pagination: Mailgun.GithubComMailgunTagsApiPkgApiModelPagination? = nil) {
            self.items = items
            self.pagination = pagination
        }
    }
}
