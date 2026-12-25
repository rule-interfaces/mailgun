import Coder_Macros
public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsFailed: Hashable, Sendable, JSON.Coded {
        public var temporary: Mailgun.GithubComMailgunScoutModelStatsFailed.Temporary
        public var permanent: Mailgun.GithubComMailgunScoutModelStatsFailed.Permanent

        public init(temporary: Mailgun.GithubComMailgunScoutModelStatsFailed.Temporary, permanent: Mailgun.GithubComMailgunScoutModelStatsFailed.Permanent) {
            self.temporary = temporary
            self.permanent = permanent
        }
    }
}

extension Mailgun.GithubComMailgunScoutModelStatsFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Temporary: Hashable, Sendable, JSON.Coded {
        public var espblock: Int64
        public var total: Int64

        public init(espblock: Int64, total: Int64) {
            self.espblock = espblock
            self.total = total
        }
    }
}

extension Mailgun.GithubComMailgunScoutModelStatsFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permanent: Hashable, Sendable, JSON.Coded {
        @Named("suppress-bounce")
        public var suppressBounce: Int64
        @Named("suppress-unsubscribe")
        public var suppressUnsubscribe: Int64
        @Named("suppress-complaint")
        public var suppressComplaint: Int64
        public var bounce: Int64
        @Named("delayed-bounce")
        public var delayedBounce: Int64
        public var webhook: Int64
        public var optimized: Int64
        public var total: Int64

        public init(suppressBounce: Int64, suppressUnsubscribe: Int64, suppressComplaint: Int64, bounce: Int64, delayedBounce: Int64, webhook: Int64, optimized: Int64, total: Int64) {
            self.suppressBounce = suppressBounce
            self.suppressUnsubscribe = suppressUnsubscribe
            self.suppressComplaint = suppressComplaint
            self.bounce = bounce
            self.delayedBounce = delayedBounce
            self.webhook = webhook
            self.optimized = optimized
            self.total = total
        }
    }
}
