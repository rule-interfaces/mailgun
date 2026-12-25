public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsClientGolangDomain: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: String
        public var isDisabled: Bool
        public var name: String
        public var requireTls: Bool
        public var skipVerification: Bool
        public var smtpLogin: String
        public var spamAction: String
        public var state: String
        public var type: String
        public var useAutomaticSenderSecurity: Bool
        public var webPrefix: String
        public var webScheme: String
        public var wildcard: Bool
        public var encryptIncomingMessage: Bool
        public var messageTtl: Int64
        public var archiveTo: String?
        public var smtpPassword: String?
        public var subaccountId: String?
        public var trackingHost: String?
        public var webhooksRedactPii: Bool?
        public var disabled: Mailgun.GithubComMailgunDomainsClientGolangDisabled?

        public init(
            createdAt: String,
            id: String,
            isDisabled: Bool,
            name: String,
            requireTls: Bool,
            skipVerification: Bool,
            smtpLogin: String,
            spamAction: String,
            state: String,
            type: String,
            useAutomaticSenderSecurity: Bool,
            webPrefix: String,
            webScheme: String,
            wildcard: Bool,
            encryptIncomingMessage: Bool,
            messageTtl: Int64,
            archiveTo: String? = nil,
            smtpPassword: String? = nil,
            subaccountId: String? = nil,
            trackingHost: String? = nil,
            webhooksRedactPii: Bool? = nil,
            disabled: Mailgun.GithubComMailgunDomainsClientGolangDisabled? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.isDisabled = isDisabled
            self.name = name
            self.requireTls = requireTls
            self.skipVerification = skipVerification
            self.smtpLogin = smtpLogin
            self.spamAction = spamAction
            self.state = state
            self.type = type
            self.useAutomaticSenderSecurity = useAutomaticSenderSecurity
            self.webPrefix = webPrefix
            self.webScheme = webScheme
            self.wildcard = wildcard
            self.encryptIncomingMessage = encryptIncomingMessage
            self.messageTtl = messageTtl
            self.archiveTo = archiveTo
            self.smtpPassword = smtpPassword
            self.subaccountId = subaccountId
            self.trackingHost = trackingHost
            self.webhooksRedactPii = webhooksRedactPii
            self.disabled = disabled
        }
    }
}
