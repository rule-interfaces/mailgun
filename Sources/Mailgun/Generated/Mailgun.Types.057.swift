public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTempleHttpapiTemplateCopyRequest: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var name: String
        public var domain: String?

        public init(accountId: String, name: String, domain: String? = nil) {
            self.accountId = accountId
            self.name = name
            self.domain = domain
        }
    }
}
