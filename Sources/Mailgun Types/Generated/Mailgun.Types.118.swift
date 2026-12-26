public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunAccountsApiHTTPSigningKey: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var httpSigningKey: String?

        public init(message: String? = nil, httpSigningKey: String? = nil) {
            self.message = message
            self.httpSigningKey = httpSigningKey
        }
    }
}
