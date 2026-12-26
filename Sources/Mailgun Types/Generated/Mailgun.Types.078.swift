public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiDomainKeyListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunDomainsHttpapiDomainKeyResponse?]
        public var paging: Mailgun.Paging?

        public init(items: [Mailgun.GithubComMailgunDomainsHttpapiDomainKeyResponse?], paging: Mailgun.Paging? = nil) {
            self.items = items
            self.paging = paging
        }
    }
}
