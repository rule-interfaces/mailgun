public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiAccountListIpsDetailsDocResponse: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var isOnWarmup: Bool
        public var dedicated: Bool
        public var enabled: Bool

        public init(ip: String, isOnWarmup: Bool, dedicated: Bool, enabled: Bool) {
            self.ip = ip
            self.isOnWarmup = isOnWarmup
            self.dedicated = dedicated
            self.enabled = enabled
        }
    }
}
