public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunUsersApiUserResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var activated: Bool?
        public var name: String?
        public var isDisabled: Bool?
        public var email: String?
        public var emailDetails: Mailgun.GithubComMailgunUsersApiUserResponse.EmailDetails?
        public var role: String?
        public var accountId: String?
        public var openedIp: String?
        public var isMaster: Bool?
        public var metadata: JSON?
        public var tfaEnabled: Bool?
        public var tfaActive: Bool?
        public var tfaCreatedAt: String?
        public var passwordUpdatedAt: String?
        public var preferences: Mailgun.GithubComMailgunUsersApiUserResponse.Preferences?
        public var auth: Mailgun.GithubComMailgunUsersApiUserAuthResponse?
        public var githubUserId: String?
        public var salesforceUserId: String?
        public var migrationStatus: String?

        public init(
            id: String? = nil,
            activated: Bool? = nil,
            name: String? = nil,
            isDisabled: Bool? = nil,
            email: String? = nil,
            emailDetails: Mailgun.GithubComMailgunUsersApiUserResponse.EmailDetails? = nil,
            role: String? = nil,
            accountId: String? = nil,
            openedIp: String? = nil,
            isMaster: Bool? = nil,
            metadata: JSON? = nil,
            tfaEnabled: Bool? = nil,
            tfaActive: Bool? = nil,
            tfaCreatedAt: String? = nil,
            passwordUpdatedAt: String? = nil,
            preferences: Mailgun.GithubComMailgunUsersApiUserResponse.Preferences? = nil,
            auth: Mailgun.GithubComMailgunUsersApiUserAuthResponse? = nil,
            githubUserId: String? = nil,
            salesforceUserId: String? = nil,
            migrationStatus: String? = nil
        ) {
            self.id = id
            self.activated = activated
            self.name = name
            self.isDisabled = isDisabled
            self.email = email
            self.emailDetails = emailDetails
            self.role = role
            self.accountId = accountId
            self.openedIp = openedIp
            self.isMaster = isMaster
            self.metadata = metadata
            self.tfaEnabled = tfaEnabled
            self.tfaActive = tfaActive
            self.tfaCreatedAt = tfaCreatedAt
            self.passwordUpdatedAt = passwordUpdatedAt
            self.preferences = preferences
            self.auth = auth
            self.githubUserId = githubUserId
            self.salesforceUserId = salesforceUserId
            self.migrationStatus = migrationStatus
        }
    }
}

extension Mailgun.GithubComMailgunUsersApiUserResponse.EmailDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parts: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        public var localPart: String?
        public var displayName: String?

        public init(domain: String? = nil, localPart: String? = nil, displayName: String? = nil) {
            self.domain = domain
            self.localPart = localPart
            self.displayName = displayName
        }
    }
}

extension Mailgun.GithubComMailgunUsersApiUserResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailDetails: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var isValid: Bool?
        public var reason: String?
        public var parts: Mailgun.GithubComMailgunUsersApiUserResponse.EmailDetails.Parts?

        public init(address: String? = nil, isValid: Bool? = nil, reason: String? = nil, parts: Mailgun.GithubComMailgunUsersApiUserResponse.EmailDetails.Parts? = nil) {
            self.address = address
            self.isValid = isValid
            self.reason = reason
            self.parts = parts
        }
    }
}

extension Mailgun.GithubComMailgunUsersApiUserResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preferences: Hashable, Sendable, JSON.Coded {
        public var timeZone: String?
        public var timeFormat: String?
        public var programmingLanguage: String?

        public init(timeZone: String? = nil, timeFormat: String? = nil, programmingLanguage: String? = nil) {
            self.timeZone = timeZone
            self.timeFormat = timeFormat
            self.programmingLanguage = programmingLanguage
        }
    }
}
