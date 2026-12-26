public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiUpdateDomainResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var domain: Mailgun.GithubComMailgunDomainsClientGolangDomain?
        public var receivingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?]?
        public var sendingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?]?

        public init(
            message: String,
            domain: Mailgun.GithubComMailgunDomainsClientGolangDomain? = nil,
            receivingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?]? = nil,
            sendingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?]? = nil
        ) {
            self.message = message
            self.domain = domain
            self.receivingDnsRecords = receivingDnsRecords
            self.sendingDnsRecords = sendingDnsRecords
        }
    }
}
