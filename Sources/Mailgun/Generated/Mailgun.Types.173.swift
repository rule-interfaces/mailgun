public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunCerberusWhitelistWhitelistRespEntry: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String
        public var description: String

        public init(ipAddress: String, description: String) {
            self.ipAddress = ipAddress
            self.description = description
        }
    }
}
