public import JSON
public import JSON_Macros

extension Mailgun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubComMailgunTowerApiAccountListIpsDocResponse: Hashable, Sendable, JSON.Coded {
        public var details: [Mailgun.GithubComMailgunTowerApiAccountListIpsDetailsDocResponse]
        public var items: [String]
        public var totalCount: Int32
        public var assignableToPools: [String]?

        public init(details: [Mailgun.GithubComMailgunTowerApiAccountListIpsDetailsDocResponse], items: [String], totalCount: Int32, assignableToPools: [String]? = nil) {
            self.details = details
            self.items = items
            self.totalCount = totalCount
            self.assignableToPools = assignableToPools
        }
    }
}
