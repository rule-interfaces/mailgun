public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunCerberusWhitelistV2WhitelistResp: Hashable, Sendable, JSON.Coded {
        public var addresses: [Mailgun.GithubComMailgunCerberusWhitelistWhitelistRespEntry]

        public init(addresses: [Mailgun.GithubComMailgunCerberusWhitelistWhitelistRespEntry]) {
            self.addresses = addresses
        }
    }
}
