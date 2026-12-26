public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiGetDomainTrackingResp: Hashable, Sendable, JSON.Coded {
        public var tracking: Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings

        public init(tracking: Mailgun.GithubComMailgunDomainsHttpapiTrackingSettings) {
            self.tracking = tracking
        }
    }
}
