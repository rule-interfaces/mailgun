public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunCerberusKeysKeyInfoSecretResp: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String
        public var kind: String
        public var role: String
        public var createdAt: String
        public var updatedAt: String
        public var isDisabled: Bool
        public var secret: String
        public var expiresAt: String?
        public var disabledReason: String?
        public var domainName: String?
        public var requestor: String?
        public var userName: String?

        public init(
            id: String,
            description: String,
            kind: String,
            role: String,
            createdAt: String,
            updatedAt: String,
            isDisabled: Bool,
            secret: String,
            expiresAt: String? = nil,
            disabledReason: String? = nil,
            domainName: String? = nil,
            requestor: String? = nil,
            userName: String? = nil
        ) {
            self.id = id
            self.description = description
            self.kind = kind
            self.role = role
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.isDisabled = isDisabled
            self.secret = secret
            self.expiresAt = expiresAt
            self.disabledReason = disabledReason
            self.domainName = domainName
            self.requestor = requestor
            self.userName = userName
        }
    }
}
