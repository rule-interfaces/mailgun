public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp: Hashable, Sendable, JSON.Coded {
        public var regular: Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp.Regular
        public var scheduled: Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp.Scheduled

        public init(regular: Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp.Regular, scheduled: Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp.Scheduled) {
            self.regular = regular
            self.scheduled = scheduled
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp.Regular {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disabled: Hashable, Sendable, JSON.Coded {
        public var until: String
        public var reason: String

        public init(until: String, reason: String) {
            self.until = until
            self.reason = reason
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp.Scheduled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disabled: Hashable, Sendable, JSON.Coded {
        public var until: String
        public var reason: String

        public init(until: String, reason: String) {
            self.until = until
            self.reason = reason
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Regular: Hashable, Sendable, JSON.Coded {
        public var isDisabled: Bool
        public var disabled: Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp.Regular.Disabled?

        public init(isDisabled: Bool, disabled: Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp.Regular.Disabled? = nil) {
            self.isDisabled = isDisabled
            self.disabled = disabled
        }
    }
}

extension Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scheduled: Hashable, Sendable, JSON.Coded {
        public var isDisabled: Bool
        public var disabled: Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp.Scheduled.Disabled?

        public init(isDisabled: Bool, disabled: Mailgun.GithubComMailgunDomainsHttpapiGetDomainSendingQueuesResp.Scheduled.Disabled? = nil) {
            self.isDisabled = isDisabled
            self.disabled = disabled
        }
    }
}
