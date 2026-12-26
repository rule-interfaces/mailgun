public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiDomainKeyResponse: Hashable, Sendable, JSON.Coded {
        public var signingDomain: String
        public var selector: String
        public var dnsRecord: Mailgun.GithubComMailgunDomainsClientGolangRecord?

        public init(signingDomain: String, selector: String, dnsRecord: Mailgun.GithubComMailgunDomainsClientGolangRecord? = nil) {
            self.signingDomain = signingDomain
            self.selector = selector
            self.dnsRecord = dnsRecord
        }
    }
}
