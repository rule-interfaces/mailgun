public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiUpdateDomainTrackingOpenResp: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var open: Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingOpenResp.Open

        public init(message: String, open: Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingOpenResp.Open) {
            self.message = message
            self.open = open
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiUpdateDomainTrackingOpenResp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Open: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var placeAtTheTop: Bool

        public init(active: Bool, placeAtTheTop: Bool) {
            self.active = active
            self.placeAtTheTop = placeAtTheTop
        }
    }
}
