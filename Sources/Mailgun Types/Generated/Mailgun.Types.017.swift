public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunCerberusCredentialsDeleteDomainCredsResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var count: Int32

        public init(message: String, count: Int32) {
            self.message = message
            self.count = count
        }
    }
}
