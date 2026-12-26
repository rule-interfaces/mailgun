public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunScoutModelStatsEmailValidation: Hashable, Sendable, JSON.Coded {
        public var total: Int32
        public var `public`: Int32
        public var valid: Int32
        public var single: Int32
        public var bulk: Int32
        public var list: Int32
        public var mailgun: Int32
        public var mailjet: Int32

        public init(total: Int32, public: Int32, valid: Int32, single: Int32, bulk: Int32, list: Int32, mailgun: Int32, mailjet: Int32) {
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
