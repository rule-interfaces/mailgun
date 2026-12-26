public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiVerifyDomainResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var sendingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?]
        public var receivingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?]
        public var domain: Mailgun.GithubComMailgunDomainsClientGolangDomain?

        public init(
            message: String,
            sendingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?],
            receivingDnsRecords: [Mailgun.GithubComMailgunDomainsClientGolangRecord?],
            domain: Mailgun.GithubComMailgunDomainsClientGolangDomain? = nil
        ) {
            self.message = message
            self.sendingDnsRecords = sendingDnsRecords
            self.receivingDnsRecords = receivingDnsRecords
            self.domain = domain
        }
    }
}
