public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunPendulumApiDomain: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var accountId: String
        public var sid: String
        public var name: String
        public var state: String
        public var rotationEnabled: String
        public var rotationInterval: String
        public var activeSelector: String?
        public var records: [Mailgun.GithubComMailgunPendulumDkimDNSRecord]?

        public init(
            id: String,
            accountId: String,
            sid: String,
            name: String,
            state: String,
            rotationEnabled: String,
            rotationInterval: String,
            activeSelector: String? = nil,
            records: [Mailgun.GithubComMailgunPendulumDkimDNSRecord]? = nil
        ) {
            self.id = id
            self.accountId = accountId
            self.sid = sid
            self.name = name
            self.state = state
            self.rotationEnabled = rotationEnabled
            self.rotationInterval = rotationInterval
            self.activeSelector = activeSelector
            self.records = records
        }
    }
}
