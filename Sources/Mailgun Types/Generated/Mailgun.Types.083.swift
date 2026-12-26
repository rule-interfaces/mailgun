public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunPendulumApiDomainResponse: Hashable, Sendable, JSON.Coded {
        public var domain: Mailgun.GithubComMailgunPendulumApiDomain

        public init(domain: Mailgun.GithubComMailgunPendulumApiDomain) {
            self.domain = domain
        }
    }
}
