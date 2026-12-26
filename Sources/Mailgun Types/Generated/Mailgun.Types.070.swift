public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiCreateDomainResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var receivingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?]
        public var sendingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?]
        public var domain: Mailgun.GithubComMailgunDomainsClientGolangDomain?

        public init(
            message: String,
            receivingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?],
            sendingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?],
            domain: Mailgun.GithubComMailgunDomainsClientGolangDomain? = nil
        ) {
            self.message = message
            self.receivingDnsRecords = receivingDnsRecords
            self.sendingDnsRecords = sendingDnsRecords
            self.domain = domain
        }
    }
}
