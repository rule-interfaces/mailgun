public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunCerberusCredentialsDeleteCredsResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var spec: String

        public init(message: String, spec: String) {
            self.message = message
            self.spec = spec
        }
    }
}
