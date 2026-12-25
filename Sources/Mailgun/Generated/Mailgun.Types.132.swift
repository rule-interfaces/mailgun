public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunCerberusCredentialsCredentialMetadata: Hashable, Sendable, JSON.Coded {
        public var mailbox: String
        public var login: String
        public var createdAt: String
        public var isDisabled: Bool
        public var sizeBytes: String?
        public var disabledReason: String?

        public init(mailbox: String, login: String, createdAt: String, isDisabled: Bool, sizeBytes: String? = nil, disabledReason: String? = nil) {
            self.mailbox = mailbox
            self.login = login
            self.createdAt = createdAt
            self.isDisabled = isDisabled
            self.sizeBytes = sizeBytes
            self.disabledReason = disabledReason
        }
    }
}
