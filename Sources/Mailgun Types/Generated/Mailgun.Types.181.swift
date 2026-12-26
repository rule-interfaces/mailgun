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
        public var espblock: Int32
        public var total: Int32

        public init(espblock: Int32, total: Int32) {
            self.espblock = espblock
            self.total = total
        }
    }
}

extension Mailgun.GithubComMailgunScoutModelStatsFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permanent: Hashable, Sendable, JSON.Coded {
        @Named("suppress-bounce")
        public var suppressBounce: Int32
        @Named("suppress-unsubscribe")
        public var suppressUnsubscribe: Int32
        @Named("suppress-complaint")
        public var suppressComplaint: Int32
        public var bounce: Int32
        @Named("delayed-bounce")
        public var delayedBounce: Int32
        public var webhook: Int32
        public var optimized: Int32
        public var total: Int32

        public init(suppressBounce: Int32, suppressUnsubscribe: Int32, suppressComplaint: Int32, bounce: Int32, delayedBounce: Int32, webhook: Int32, optimized: Int32, total: Int32) {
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
