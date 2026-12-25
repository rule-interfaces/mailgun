public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiUpdateDomainKeyResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var authority: String
        public var selector: String
        public var active: Bool

        public init(message: String, authority: String, selector: String, active: Bool) {
            self.message = message
            self.authority = authority
            self.selector = selector
            self.active = active
        }
    }
}
