public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiAccountItem: Hashable, Sendable, JSON.Coded {
        public var ips: [String]
        public var domain: String
        public var linkedAt: String?

        public init(ips: [String], domain: String, linkedAt: String? = nil) {
            self.ips = ips
            self.domain = domain
            self.linkedAt = linkedAt
        }
    }
}
