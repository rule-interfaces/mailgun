public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiUpdateDomainTrackingUnsubscribeResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var unsubscribe: Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingUnsubscribeResp.Unsubscribe

        public init(message: String, unsubscribe: Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingUnsubscribeResp.Unsubscribe) {
            self.message = message
            self.unsubscribe = unsubscribe
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingUnsubscribeResp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unsubscribe: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var htmlFooter: String
        public var textFooter: String

        public init(active: Bool, htmlFooter: String, textFooter: String) {
            self.active = active
            self.htmlFooter = htmlFooter
            self.textFooter = textFooter
        }
    }
}
