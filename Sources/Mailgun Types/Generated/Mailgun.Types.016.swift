public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunCerberusCredentialsCreateCredsResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var note: String?
        public var credentials: [String: String]?

        public init(message: String, note: String? = nil, credentials: [String: String]? = nil) {
            self.message = message
            self.note = note
            self.credentials = credentials
        }
    }
}
