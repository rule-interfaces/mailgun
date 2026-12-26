public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiListDomainResponse: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int32
        public var items: [Mailgun.GithubComMailgunDomainsClientGolangDomain]

        public init(totalCount: Int32, items: [Mailgun.GithubComMailgunDomainsClientGolangDomain]) {
            self.totalCount = totalCount
            self.items = items
        }
    }
}
