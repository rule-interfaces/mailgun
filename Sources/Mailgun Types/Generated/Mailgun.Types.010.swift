public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiReassignDkimAuthorityResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var sendingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?]
        public var changed: Bool

        public init(message: String, sendingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?], changed: Bool) {
            self.message = message
            self.sendingDnsRecords = sendingDnsRecords
            self.changed = changed
        }
    }
}
