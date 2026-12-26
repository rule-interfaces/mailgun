public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunCerberusCredentialsListCredsResp: Hashable, Sendable, JSON.Coded {
        public var items: [Mailgun.GithubComMailgunCerberusCredentialsCredentialMetadata]
        public var totalCount: Int32

        public init(items: [Mailgun.GithubComMailgunCerberusCredentialsCredentialMetadata], totalCount: Int32) {
            self.items = items
            self.totalCount = totalCount
        }
    }
}
