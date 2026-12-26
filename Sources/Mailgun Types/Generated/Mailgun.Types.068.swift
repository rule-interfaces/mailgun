public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiAuthorityKeysResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunDomainsHttpapiDomainKeyResponse?]

        public init(items: [Mailgun.GithubComMailgunDomainsHttpapiDomainKeyResponse?]) {
            self.items = items
        }
    }
}
