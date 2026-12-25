public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsEmailValidation: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var `public`: Int64
        public var valid: Int64
        public var single: Int64
        public var bulk: Int64
        public var list: Int64
        public var mailgun: Int64
        public var mailjet: Int64

        public init(total: Int64, public: Int64, valid: Int64, single: Int64, bulk: Int64, list: Int64, mailgun: Int64, mailjet: Int64) {
            self.total = total
            self.`public` = `public`
            self.valid = valid
            self.single = single
            self.bulk = bulk
            self.list = list
            self.mailgun = mailgun
            self.mailjet = mailjet
        }
    }
}
