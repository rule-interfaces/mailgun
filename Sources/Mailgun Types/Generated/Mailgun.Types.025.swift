public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiAccountGetDocResponse: Hashable, Sendable, JSON.Coded {
        public var dedicated: Bool
        public var ip: String
        public var rdns: String

        public init(dedicated: Bool, ip: String, rdns: String) {
            self.dedicated = dedicated
            self.ip = ip
            self.rdns = rdns
        }
    }
}
