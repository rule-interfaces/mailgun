public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiUpdateDomainTrackingClickResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var click: Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingClickResp.Click

        public init(message: String, click: Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingClickResp.Click) {
            self.message = message
            self.click = click
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingClickResp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Click: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}
